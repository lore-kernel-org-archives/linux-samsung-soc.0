Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796169760;
	b=1z/d9PIfxVK/3v5CKhlhCrzN5GqvNMzSrsuH71htUrYtezDFHIFNjZ6HnM3PJYTsZcKj
	 LCRHDaNGIMyEJuEIVH3Thgtl0VG3KCIH7KdHCf7cLIKphq8tCzNlXttctviV9jdUD/DsN
	 +g8zipq4Sk1OCf5EdBE0RvjWxc/umQQNEKCE8rfuVlIKeJI5hYY7CRMeodROMd7wKLM/1
	 o7bN77PY16G6HT5+mBvJ/v6S6C4mXTjhxUyCUffEG2PRj2ejDX/HqvnUC96q2CVKupdoC
	 F2tPKMaO1bOqaXpMPv2tX8Qsofmt39mj7LosFUCBM3vhJKoxtATQ0nNpA7ZbCwgX8jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=qODBKi1tJkeVH+Ezt7URhc6+QmhxgfQ64mJ+J9/+FTE=;
	b=ZZAfI/5WDeTW4F5YYGKipev2B7cflWqJOydGcKGzTp2Rviup5O2SQtuEWwxo359/jZrX
	 CjgNqJ703PgRgrexO4QL1ELS/ZN04voR9AjG/2+YZAxsRUjBkNYGtia0l86BUcOnGgES2
	 /0C12lt6kwWn8rG4Jtmqfa8YjNNs1lHjTeVtB0Wmn1ztst06D8KuT37tAPQiK/Xo+CwIR
	 tDiZHgV6EfS1P0vlk4VfM4VCgxoGiQlSAMUONQnu66DmhoW+zFv6Ke8S2J71Qn/TLn7TP
	 GqWa/j5SSK6Gp+rGuaiLKSKtyzaKbtMM6oeSga0EpSBFa1iEayX/sk5CW5J1JdHrWSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7tNIaz2;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D585A606A31A
	for <linux-samsung-soc@vger.kernel.org>; Wed,  2 Dec 2026 00:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D585A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7tNIaz2
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a3c08d6928so19081682c88.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 01 Dec 2026 16:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796169759; x=1796774559; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qODBKi1tJkeVH+Ezt7URhc6+QmhxgfQ64mJ+J9/+FTE=;
        b=t7tNIaz2zTmcgdiByU8YWS0tM5AahCiTYzCVX8u3Sca7Ay2N2MPLP2bUdawSoLdd72
         /YAsTKVMd4NhHAutHa8dhwhgvVNWUfK57NcwEW86ChmwwMdIw2XnX25NSDrHwCm4Wd7L
         aUYBUUnyzXtWFyiSLI//5gez+3WjaKCF8is5lvBL6CptA1XOUrNiUrtR4HYMWjpG/zdC
         lYhGNraLetWo5iBcd1LkF2K/EFvcqihigrzSYHzkhwBhgfnv6DkCZnCV+kRG80wCKWtv
         SBmZSN+NnRmeo+HHv59W3Wy/1wW5xqR1zTU7rLJDF8gqZHinMLMWSKIX//nUcubOvA5n
         OYWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796169759; x=1796774559;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qODBKi1tJkeVH+Ezt7URhc6+QmhxgfQ64mJ+J9/+FTE=;
        b=HAmaPqkS9kisEHgzA0N3oGe4W6g6CN5UVHDhwVYK1fZut3UYBGfDkadv+0RvhR6RmJ
         /CBt+xqIvxgYC2aaSQtf/Ibse3hYRaW7mkhJemTd50pZIDhM8jabXw5ciaIAs7prJSUK
         18fCmJUCoSWf6CEoTQl16T2CwBeYEX5FRWahm6OkLheJHmhBA8jr7KWBa4OfRIZdAmSS
         SSQG3KX/bVAvfQ6uA/FUl0+OBCigFjWzCyePgEpTA0fGnDQF5FQ7iETWPYLe/A2kkT3Z
         A1nieZngHbZt5szh0KPgrhvuGUrHDniX38r6EFCOH7E10TFvk/5w9COVIn5EZ42cEnSU
         8N6A==
X-Forwarded-Encrypted: i=1; AL+hErGpzE6h0cLspFVmBSh2qQLGu71rWI82OyWKqFHrBq44GgDqL9I8mFFtqYkoykIntMzsIt6uGnAOQvb55SVww1epzw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+EiPtgTFa4C2LWWR9wm0a2rivl0f3XzR1BtSiR66MyYJXjfrN9
	Rb+QS/vbwFzDxzuYSkm8DskBzs6f3vd/o+ddzXHa3ZYZ4gCEiMz9ZmCq
X-Gm-Gg: AZFdTZf+Uqu/Msh6aBfPqJNHEzZxr3P4w1yXJi4g+4hBMg7ne8GeV6WuTgDfLnDhlZ4
	j4IQ2XVxbFYDfYjrPDRZ0w6a8FF/3v58aP/GH/Oj5fJxZRmKYdqbuiT2fyORhqjboiC6EpiI852
	twsWVZIhyU27aR5iyWpTgkM+CUtDtTUWNYP71XyQGPFthS5DfKFlb0TDn6Rjz+q/nhBdBK1FeRI
	0Z4R9YxKs/uG//TVoY5z1G3FHuEvDw7J+M5YY2yZtEvWnbvHnUzOkNUpk/s4kpJ/xfkjtEWMCvX
	iC0v653IJYWZ8nkpksu/jXN6HKKDhjz5jqEJYZ0EesdzeLa3jG41npmUcaEEjIzS4ypsAoBU9jm
	qSRYmqZYklwqpXC1+oNxv8iv7PoO0ZQA5DDVYNnXuZ54sioj6/PyI1UH4uhTXCPRinJ7EyrBits
	4iR6rQ887/VRvo5LJfiJgxPowvRF9LCk0RM0eBn80szFEJcyBuH7DdtRe4BzQ72OWTBAuJOOGlP
	OT8VM3vgAT+WM1pExSbASRL12PazXLGAIxCsG5cwGiusTd8sigJMQn4UydvL9EWQ0IImhrPgAuN
	oSoqTUfIl7xPMG2fn5Q0Fx7UFJujDbW62KVErzAW33rBOznvsvdo1vO0wg7/VBOSUB4N
X-Received: by 2002:a05:7022:23aa:b0:1b5:23e7:3387 with SMTP id a92af1059eb24-1b55688dd29mr51648768c88.19.1796169758839;
        Tue, 01 Dec 2026 16:02:38 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:2b2:524a:9b40:57c6])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm138711534c88.14.2026.12.01.16.02.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:02:38 -0800 (PST)
Date: Tue, 01 Dec 2026 16:02:37 -0800
Message-ID: <6bd80b6677d42da1b5916a57081aa8dc@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Russell King <linux@armlinux.org.uk>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Mark Brown <broonie@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	patches@opensource.cirrus.com,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/4] ARM: s3c: crag6410-module: software node conversion and cleanups
In-Reply-To: <1499e55b-cc6e-4818-9422-d8939fbc59ff@kernel.org>
References: <20261027-crag6410-module-swnode-v1-0-2f885799b6ad@gmail.com> <325f9e8691d99808ca84e9b1d30a6718@gmail.com> <1499e55b-cc6e-4818-9422-d8939fbc59ff@kernel.org>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Krzysztof,

On Tue, Dec 01, 2026 at 04:53:58AM +0100, Krzysztof Kozlowski wrote:
> I think I dropped them from my queue, because they have Sashiko comments
> which look valid. Did you investigate these reports?

No, I was not on the Sashiko reply list and have not seen them. I will
review the reports and fix the issues.

Thanks.

-- 
Dmitry
