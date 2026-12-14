Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214233;
	b=d3eHO2ZkIiV5dIF6gLVLt23+uCTm36EObaYRQTY0+LX5Sq03nWWH+LvCuRDSiMb6RfRY
	 2FnbUWd0QS3XuW96k5+PtRoRxXSXHW4dax+6/K8Yx5qFg2h8arXz+CT0L43aUMBfxeOai
	 /pXku+Sbebc7wHbrWor/H6G8M5g1nI1kuVKXuVYgEKe5pPycJZnRvYDmPXWgmqp7lxpx+
	 1v5vFZgFg67jsc//+1fPz/VYkhw23zou8JDOM0W9Y3QJXCvJNfeQAzPVZl32k8PDypjmS
	 R174/JfJ2A00PtiD2KMRjSK/0Z6NuKodjDYlVjtuLkpDVSFGtglyFdc1vLP04gjuPLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OtE3Dib+CC7m6OnjrYe/heupFsm89DvfEXdmQJAO8gc=;
	b=h0iAL6QxKLNaDDe6hZBLbgaVwq6SJCP2ga2lANk1MKbVJgML7qAprwU4DO1QmTnpXAzq
	 Mr0go4jGL3PgOkAcwf5syhdR293OV2TJdCTkvMw/8d1YwXh1HYm7PNX8nJSlPrxBlMWzZ
	 Sq/QGDVrD6nvP10GsTV4Zsje6WOmNXzn/84+6AovIrHnTNaf6Ej3g8G+roM5ZFR5bYmIf
	 PpRKksoyS6LcfXIqp0ggualUaH9YNuWugZ+tPKa5R2uefGJi4ozvRPVyiFXCzmqE5nYRD
	 YArDfxvkCWbKsXmJk6POLdi6isEKktz/36OEwgiJQjH4qp4rPbwOAuBgF4Uq7IL4OGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7vxtG0I;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDEA606A31D
	for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 02:10:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FDEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7vxtG0I
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-57e4bd7fb1eso919860b6e.0
        for <linux-samsung-soc@vger.kernel.org>; Sun, 13 Dec 2026 18:10:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214232; x=1797819032; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OtE3Dib+CC7m6OnjrYe/heupFsm89DvfEXdmQJAO8gc=;
        b=k7vxtG0ItZzgwrP7TC0nLw4nXgOf+A6GkDF42t2x6SpmpDwN+veJq1jUCgWlxwMJUL
         9P4Uej9gMsrV459bdMfKNVeGk3Rz/4cRI3R5eD/5MeyCV7SWssaSvqJIX+9jTyndB5R6
         PGWJ77mYEETSda9oAFjswBccqfwhD2ADWQm8IrC7uY02rg/YFYi08LsoRteu6R3+0gMX
         G0KQoLyK5Yv63q14a8mYIN9QGu+ZJTar/4rqNPcaAaqlsg2nKdIa76Jrqq6KCYdvI4TN
         HMRSSBlSjoyP7wbMUUxmgyUaRP2/sJ/RwRU8LxG+7IGWV+Sb50UBxPOxwFl0ZqvzXhEZ
         Dv8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214232; x=1797819032;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OtE3Dib+CC7m6OnjrYe/heupFsm89DvfEXdmQJAO8gc=;
        b=GjcxwoPPzPs3I2pNfI5z4BCo8QUpT9Eru7PhelfoY9rNHaG+9ygLrTpJeSPL298dU8
         RC5HyE9r5mQARhQtcLvG3981649LB9zoA7GuAwFBMuruF/nPNehqM/ddbjc52G//HMWL
         NO+QtohehHutA329ev0eJMNcoJGEgTQQ89QFR1QBexShy/00qJ3+QR8Puk6aicCiwiSb
         TdfU40jNNX9cvBL3gYrKkrzPZoha0v+JOF/aQM31b5ECQzrVD76qZ5yrcnXV9o0Vt47H
         M8WeNdli6jCSIkejgb9dTHNxrwFISJK7+wn5dgwXMgay8y3+dljIJ/Z/ddeHxv/vW4Sf
         Clxg==
X-Forwarded-Encrypted: i=1; AL+hErHZ94kdBArAJTEfjd7eH+Um9KCC+ilcMP8zX8HNqr2kB37QxZsw9rvwmL4iQc4qTLVaUZKzbvt8HYpcUH2E4FBi5w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/VEYmf3uRRB89msDxYP68fh5ygMSijK5IKjkkkbTGBixxdzhZf
	IxC/cM4POnuYY6HFXXTo446szqy9+N7h2+sReVD0TEf/4sTTGLPbCH0L
X-Gm-Gg: AZFdTZeMn00CLKzZ12tl8pKj4Z8+LV7VNRkf+Lqm5xkjMJSrOSxmbL7kFl+Wr/IWFqT
	gkezrJm649iHV1PnTeTsF0NUa+D8DB+y0Z1U/PMGTsw58EsWgDbIobA21M6pFJE1ZzIRxaoUZeF
	+f1RxKLMZQ0KTk0szbDdIP+W9IkQsOWV8uFd4xu1dK4KtKUCeI/4P7yau9M+y05Q0b4E0nZK9oi
	L21t9ifiTb+g0ncailOjxRgMtNX5GeupuhgS6eocS9GQ2K3C4yx4RbboumUAZYnW/fgTYSmx7TI
	b+CvbstbcV65okjoB4TVdR0uY9uCWmgKSyEoZs4aGg6BMc97tcRnVA55yol8j9vibMboH3HFWTM
	qVxI5Ssfo0NtralDNwEx8apD36ZFX3o9UggrLaRRlMGIR9L+5yZsrFL7N1D0alezxM4d98IYCLM
	eREVRoUWiPL2Mn287H9GzKkjjaUsiVUmIAmsSfsHB///Ka4UatqcmEoxhKvtUzGppxT0/OfGHHU
	cBUw/bPuYjnCQYs7p/L6I6waZBM9KdwvwdV3RyXOJFaQfmW1WraB7ksg0iBgXRzUlebFvWifQJs
	v8wsXlDBpMnhyqVa9rGZXpdcbFQ6c93bCFNjMkuIEcIscWuaY922G6o5JRYU7e3vylwOMjPeYbj
	9nb5ZSTZn/0KmioRt58G/KkowpmKwjw==
X-Received: by 2002:a05:6808:221b:b0:4b3:98f4:f057 with SMTP id 5614622812f47-57fed868a5amr7942033b6e.3.1797214232571;
        Sun, 13 Dec 2026 18:10:32 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe71bf3dfsm4655550b6e.14.2026.12.13.18.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:32 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Douglas Anderson <dianders@chromium.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Joonwon Kang <joonwonkang@google.com>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	=?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
	Subhash Jadavani <sjadavani@google.com>,
	Lucas Wei <lucaswei@google.com>,
	=?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Brian Norris <briannorris@chromium.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Conor Dooley <conor+dt@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org
Subject: Re: [PATCH v4 0/4] mailbox: Improve the mbox core then introduce the goog-mba driver
Date: Sun, 13 Dec 2026 21:10:29 -0500
Message-ID: <20261214021029.2367657-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211025619.3129204-1-dianders@chromium.org>
References: <20261211025619.3129204-1-dianders@chromium.org>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[1/4] mailbox: Allow #mbox-cells = <0> without specifying a custom xlate
      commit: 4dd747770720
[2/4] mailbox: Find a matching mailbox by fwnode rather than device
      commit: 7ba22da0ac38

Best regards,
Jassi
