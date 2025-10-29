package com.example.toastactivity

import android.app.Activity
import android.os.Bundle
import android.widget.Toast
import android.view.View

class ToastActivity : Activity() {
    
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // Display a toast message
        showToast("Hello, this is a toast message!")
        
        // Create a simple layout that will show when user taps the screen
        setContentView(createContentView())
    }
    
    private fun showToast(message: String) {
        Toast.makeText(this, message, Toast.LENGTH_LONG).show()
    }
    
    private fun createContentView(): View {
        // Create a simple view that shows a toast when clicked
        val layout = android.widget.LinearLayout(this).apply {
            orientation = android.widget.LinearLayout.VERTICAL
            setBackgroundColor(android.graphics.Color.LTGRAY)
            
            val button = android.widget.Button(this@ToastActivity).apply {
                text = "Tap me for another toast!"
                setOnClickListener {
                    showToast("Another toast message!")
                }
            }
            
            addView(button)
        }
        
        return layout
    }
}