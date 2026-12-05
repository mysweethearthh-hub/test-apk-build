package com.murad.notes

import android.content.Context
import android.os.Bundle
import android.widget.ArrayAdapter
import android.widget.Button
import android.widget.EditText
import android.widget.ListView
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity
import org.json.JSONArray

class MainActivity : AppCompatActivity() {

    private val prefsName = "notes_prefs"
    private val keyNotes = "notes_json"

    private lateinit var etNote: EditText
    private lateinit var lvNotes: ListView
    private val notes = ArrayList<String>()
    private lateinit var adapter: ArrayAdapter<String>

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)

        etNote = findViewById(R.id.etNote)
        lvNotes = findViewById(R.id.lvNotes)
        val btnAdd = findViewById<Button>(R.id.btnAdd)

        loadNotes()
        adapter = ArrayAdapter(this, android.R.layout.simple_list_item_1, notes)
        lvNotes.adapter = adapter

        btnAdd.setOnClickListener {
            val text = etNote.text.toString().trim()
            if (text.isEmpty()) {
                Toast.makeText(this, R.string.empty_note, Toast.LENGTH_SHORT).show()
                return@setOnClickListener
            }
            notes.add(0, text)
            saveNotes()
            adapter.notifyDataSetChanged()
            etNote.text.clear()
            Toast.makeText(this, R.string.note_added, Toast.LENGTH_SHORT).show()
        }

        lvNotes.setOnItemLongClickListener { _, _, position, _ ->
            notes.removeAt(position)
            saveNotes()
            adapter.notifyDataSetChanged()
            Toast.makeText(this, R.string.note_deleted, Toast.LENGTH_SHORT).show()
            true
        }
    }

    private fun loadNotes() {
        val json = getSharedPreferences(prefsName, Context.MODE_PRIVATE)
            .getString(keyNotes, null) ?: return
        val arr = JSONArray(json)
        for (i in 0 until arr.length()) {
            notes.add(arr.getString(i))
        }
    }

    private fun saveNotes() {
        val arr = JSONArray()
        for (n in notes) arr.put(n)
        getSharedPreferences(prefsName, Context.MODE_PRIVATE)
            .edit()
            .putString(keyNotes, arr.toString())
            .apply()
    }
}
