"use client"
import { useState } from 'react'

export default function LookWhatICanDo() {
    const [count, setCount] = useState(0)

    return (
        <main>
            <h1>Hi!</h1>
            <h2>Tell me how high you can count.</h2>
            <button onClick={() => setCount(c => c + 1)}>Click if you can count to {count}.</button>
            <h2>You can count to {count}! Good for you 👏!</h2>
        </main>
    )
}