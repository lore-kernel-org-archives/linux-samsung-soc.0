Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975065;
	b=rN1qMehbcVBxmfPaE0bQkdmluNwe+Htv8n8pjNyFmLvP0C47L6O60xtB5reT4Vi2EyOI
	 p9SJiij2LHIsrgtv1bNZ/NwLZZiOuitDz6I7jXp48TtFmDpcwAnowniR1z3CYW/6ZGIaE
	 DyzaSyQq9VGTTrAGFuKOW/47zqKzCA8ShRkubkPzBLQ1dOUiLkU8BJ49zTMpL0jOthe6z
	 wJS6lfyl832sm2peJhMetM8XPz1JWirnHghaLcETOKT+FhKMYSUkFSgX9g3+s1j/JOwBD
	 BvRePFVJ3UgAu1mWJkhIKBJ14cQir7Z6LyZQQqkqw0dVJxMj2pJXmo+QgsAEVKMgIsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 From:To:Cc:Subject:X-Mailer:References:In-Reply-To;
	bh=9ZwevVLUBE2CU2lt0LtueYR2WrQPR4hmcnEFejO7xHo=;
	b=Yo694AWifLcIki3jvxV6C4aaBQp3Ceb3trKXTeEB6m9dRDbBSSXNOtRQ3SVWmMLUiXhz
	 uf1xvGn+Ua9gZdFMEpo4fN/wP/AVFBWqQoQte2X2hjclxKFNmL7Ee+OewCZTe5fLYNhgh
	 5TB/Wu3PE731FgyaBRKolMsjDC6sEFuWtfIRNqyT6nHgOdvP/SZrWmp4x1QeBF8P1m+6a
	 /uGXRqeM8OoTPQcNRpPcERdQvmdIh/AoqC7Fg+Ggx/fUZWF3JC6tscSd1ddLUJhpfR6k6
	 hHJJxvWOONnkTJY1LxPC949KRujhtto4EJTYs5LjPzPf1LQgVbe3Xd9i4Nilb0sql+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ebaz7q76;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A1C606A31A
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 21:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8A1C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ebaz7q76
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f13c94e364so334523f8f.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 13:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797975063; x=1798579863; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9ZwevVLUBE2CU2lt0LtueYR2WrQPR4hmcnEFejO7xHo=;
        b=Ebaz7q76sx6o61p4QfLXbsovECvWkcwi/x/mA3eh83Mf8vhXJFoar0g3hewXifMB5M
         /PupeZ0dvkPgB2xR7bkkmCI8S2WdSHSAk98Z/mIKTdNngOjzdeYns6OE0tc9KAEqi+6B
         r1hUcK3Oq1kNvfz4tSjTsDem1fKDKwHf2FVw4ombe5TtjI722BO3WjH3bfyDKoncBLkL
         Na7+dRB6+P5Pnw7Pffmi+tFMwRP+KOPmIdgq2yU5o73eg3JdZ3fsNi8GaucPEprIBRzu
         1HlAP4ByCdCAcgcCG4FWxZcBdNkKgR+KxKFq95+xn34jNmtmBqAM4QKjC+EyxYHcwLzi
         z1KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975063; x=1798579863;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ZwevVLUBE2CU2lt0LtueYR2WrQPR4hmcnEFejO7xHo=;
        b=O+ZCdE08SN0T4VOzYSNbC9CbKr+FgdRXyP1DG94omOYo7c7GxBq8EKj2pUO1J32oAA
         /29ge6Jpv6jwwo3HtS9ShWGUaz8/jkdg14oR+U1YeAZyvghDrnr0fcTTjExNpI7Gai8s
         GfSoFO1AFosL231mDARvZOlEXBUdxdvnfYgf4nNDKs2VPmaP8qLaNPvdImKV05vWuR3E
         JwVE18j27xPX75ammsTVDWt9QLAI63eLufgU1PFAKlHU4ZP0bRIzvcVsl+S6X8hMfwAD
         R4iW4+B21dOPMfMWlQ/lBHcwoWhDzz9rmcEYc1M/nruCRX7VAfpGLPBo2ZeGAuiIgdyW
         9uOA==
X-Forwarded-Encrypted: i=1; AL+hErHJo5DThwX3YEib0AcZ5CeXpynk9CnfuRMKhh5l4ZMTMy2WeJCGZ7nwiTydiUUJS4TdxModroIHd0WCXZKtNDlqZw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHpgV4q4Srl2H/SCSzSMj9pVcSurmSMiWOBmCSsJ2CXZBkvGgIs
	V2KHXRXanxXsPXgGfhiR93nRy30jwuDWujp7h0IzUym4quVmHYgDjiKGQBPD1RMTn1o=
X-Gm-Gg: AZFdTZeZZvLgPWOWosDI+RXh2VieeQX55H0YDGiWwdRRUe64Dc8cCfeQGntucp6Q0ky
	gTU+BRgu22/Bl4NRRyp9X4AMna+uWBCtgS/uCGQjv1AnAWuEYV4MTUV4sgMHCAdXOeOj5hpTa1+
	WjGT8CnEd7UxuefDWGsgrNeKCDLlCBo8cGoThxydgxUgh7VB1R1Lbv7RxiRI2H0BdcXJdkATaec
	J8LvEyptWs6avFcBeuAluMCLa8sQpaBqCLS7ystlpxUGO1E67MmY639hY3RampPLH0grb/ZkX7a
	x1CrJoeWv+yS/DiRRYuBYVV6LGnGfHXsmauEepnDmk8hdUNMhuCgnMkAJUj8RoIjas/XfHBX/S+
	hRKj2nM+YnpIBMz/kDEVqIgVJZ4t5HdsDs/OtB3UP6tq69rO/nLMTGeCSFpZIsgVuS6V/qBHz1r
	n8D+fB5mkCyqj5G3HkHfIpP1WOl5egWzmlD8VpOYLz7PhGkjNKGt9ILTSKATBOt74DiwqPBl0Zt
	GKx4F1TEE78E5z2sVQ3sYoiDFDgVXEz/tz/iK1zbLGjC0TJU2AelKaE96BOAJc3zYZ1j0mlXA6r
	Ntb60X5uHX51ArOBCrd8a1+NLMZnweYIU6vbCtjebGT/IsOWRx01q/aCZnPdCpAR00pw5pTpgR5
	WnBTZvG9Fijrua5N7C041Z8aqKE8zksP8D1dwzXkE+KAVfo5ybMZoUwr/YfKdCOnk1/9yLYPpNv
	vmOEsUKUMQ0+0k3tIPTKfSpYsplN5658p7z0Vv03Szlt4GMgftvm+WdrC3/8QbMuwaVcyoBpEOh
	3PI77Bt9dQIzSAw3iDb/2+DG2DDX04jmL+A43bqHtNjRJmFLdI/ulPszt9PGHfR6es=
X-Received: by 2002:a05:6000:144d:b0:4ef:69d9:46b5 with SMTP id ffacd0b85a97d-4effbcba456mr6046445f8f.18.1797975063290;
        Tue, 22 Dec 2026 13:31:03 -0800 (PST)
Received: from localhost (cmbg-19-b2-v4wan-170160-cust746.vm17.cable.virginm.net. [94.175.82.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm21526312f8f.58.2026.12.22.13.31.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:31:02 -0800 (PST)
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 21:31:00 +0000
Message-Id: <DNRKYRZNTI68.IAQUFTSOUNUQ@linaro.org>
From: "Alexey Klimov" <alexey.klimov@linaro.org>
To: =?utf-8?q?Adil_H=C3=BCsrev_Tepe?= <tadilhusrev@gmail.com>, "Thomas
 Turner" <tturner@lineageos.org>
Cc: <linux-arm-kernel@lists.infradead.org>,
 <linux-samsung-soc@vger.kernel.org>, <linux-clk@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Sam Protsenko" <joe.skb7@gmail.com>,
 "Krzysztof Kozlowski" <krzk@kernel.org>, "Sylwester Nawrocki"
 <s.nawrocki@samsung.com>, "Chanwoo Choi" <cw00.choi@samsung.com>, "Peter
 Griffin" <peter.griffin@linaro.org>, "Alim Akhtar"
 <alim.akhtar@samsung.com>, "Stephen Boyd" <sboyd@kernel.org>, "Brian
 Masney" <bmasney+clk@redhat.com>, "Jerome Brunet"
 <jbrunet+clk@baylibre.com>
Subject: Re: [PATCH] clk: samsung: exynos850: keep APM RTC PCLK always on
X-Mailer: aerc 0.21.0
References: <20261214-clk-exynos850-rtc-pclk-v1-1-fe2c5f437a2e@gmail.com>
 <DNL8NDTLARJN.2DZ1YYGP5MCD6@linaro.org>
 <20261216200820.3705962-2-tadilhusrev@gmail.com>
In-Reply-To: <20261216200820.3705962-2-tadilhusrev@gmail.com>

(adding Thomas to "To" list)

On Wed Dec 16, 2026 at 8:08 PM GMT, Adil H=C3=BCsrev Tepe wrote:
> Hi Alexey,
>
> On Tue, 15 Dec 2026 10:35:54 +0000, Alexey Klimov wrote:
>> Well, I don't see any data that confirms that APM is Cortex-M based.
>> It looks like Cortex-M though.
>
> Agreed -- I don't have a documentary source for the core type either, jus=
t
> the look of the firmware. I'll drop the specific claim and call it "the A=
PM
> microcontroller" in v2 so the comment doesn't assert something I can't ba=
ck
> up.
>
>> How to reproduce this?
>> Or did you manage to pull ACPM logs somehow?
>
> It's deterministic on the XCover5 (SM-G525F):
>
>   - Leave gout_rtc_pclk gated (the stock state once rtc-s3c has probed an=
d
>     disabled its unused pclk). Then power up any of the APM's coprocessor
>     peers -- WLBT (easiest: bring up the Wi-Fi stack), GNSS, CP or CHUB -=
-
>     and the whole SoC warm-resets about a second later, every time.
>   - With gout_rtc_pclk marked CLK_IS_CRITICAL (this patch) it's gone: the
>     coprocessors power up and stay up, and the 1 s reset never happens.

Nice findings. I am too far to bringup smth from that list now on
WinLink board but I think Thomas already was playing with Wifi on A21s.

Thomas, have you observed/reproduced this? (there is also v2 of this
patch on the list)

> I couldn't get the APM to emit a log over any channel, so for the "why" I
> traced it statically in the ACPM firmware image instead. The routine the =
APM
> runs for a coprocessor MIF/power-grant request does an APB read of the RT=
C
> CURTICCNT register before it issues the PMU grant. With gout_rtc_pclk gat=
ed
> that APB access has no clock and never completes; the APM spins there wit=
h no
> fault reported and its watchdog warm-resets the SoC ~1 s later -- which l=
ines
> up exactly with the behaviour above. (That 1 s reset is in fact what I'd
> first misread as a coprocessor-side fault.)
>
> I'm happy to share the exact image offset / the register access off-list =
if
> that's useful for confirmation, or to fold a trimmed version of the above
> into the commit message for v2.

Yes, that would be interesting and useful.

Best regards,
Alexey
