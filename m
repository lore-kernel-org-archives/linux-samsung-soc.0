Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349470;
	b=nCXHKcqXy1GVWSgFnaXkl4VCMJd9CalfxJeRmtjCLxWoklssa1KfkY5TCmITLvEF2y1j
	 mLiiKT0Wf2+jBf5XWaB3WbNbO+uTNaJhk58q3MVal3pS1EsB7+RIlCA/E6hjMmMPEdar5
	 YIpG7j8Dj/jASjzQYkKAk8ze2rl3VTIByJP8O4S0lpo0JKgoJPXD95UVmQTAKKdhQfds5
	 fOShfoh8snhi51Ibi6ZhgetlYKMNVf83FyD9D0NgBYwlRTMu92655OREraG6KbO86rJOF
	 6xLA5QPVFGJhuhI2u40+irVpe4N3YMgqu9OAyqbJp3BNlj+JEkFZDEyxYYsiU3++fJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DONRUAyUSZQOmCjXL4nOVzVVliV9n2/8LdPxhLz8Brw=;
	b=QxBItuLX1khGO/vgZ1pwDl1rhjncedhVenD8ih2RkVGN20iZtKNzVNJRgOrHl3mR0clH
	 21SHQh6qRgP+YWip48aGxUH0nE80mWEGuIc+SOBWInTQglshVc/Rxk6bDE4NMza6pp88q
	 kmrN+xhctiaaz55jsmpT4mZ6A/sJujBVrJCnsw2iJbLq6S4wkmXAqHQulO1+OT5aHf8av
	 1biOkYavgKhniujJIPd3A1SX0gwRlMGfdmbKoNvweTKuEUUYdhIuNk2ysfvjd0X67lUVW
	 aetZ4d520JxE3f0t934x06JrUXXcvini6m20Jrdu5gbutG2nbSmLcra4chI1RYq3aaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f8iJRejm;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82515606A6AE
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 15:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82515606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f8iJRejm
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c527383d51eso152619466b.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 07:44:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349468; x=1797954268; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DONRUAyUSZQOmCjXL4nOVzVVliV9n2/8LdPxhLz8Brw=;
        b=f8iJRejmde4pt6FJs2jWx/RlgRmJVxs9eEmZE8qccx6VR+Pq3MmB32pIF8YgO58vY4
         gYY3RAYpjr0iLv0r+vOpJgaZceP2s26vUp7opdzx1tiQU1RBsoaPns3YV4rcAQBUqn3a
         0YskpvWQcUb/gh53/7t6PZrpcrrxHUTdkd0+e0INwOnscxT0xm0FqX3+cV4rTCFIQq3m
         G5GcfUcpw2HnC7jUZ7n60HlurT/l9IcLdhm6k7NB25GKB80uR/PoVaDqT5YK6Lb/GFnu
         M+VFKpKqswmUTkIAHDT1WVQmg6lGlLyu2hcGf9erjGC2noF7eAq9HkHb4hzOd19EkHWx
         dXPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349468; x=1797954268;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DONRUAyUSZQOmCjXL4nOVzVVliV9n2/8LdPxhLz8Brw=;
        b=1zN4juTsTBGaMllZZ8qO+9I2EYTO+HCIlUtT1zcKN9lDRPggSjIlHTJV5iBAFm70JE
         XVVAxwKu7cCzGDbzsAG99zF6F4rVjH3h3yI8AEJ1uZlgyCiZJvfapPymbDCNgLEE6eE3
         dlZDHQO09SJF3uiGT9JoNyF8kfg2z/Kcf2M4g7e9gBbLRtBrc8D66QcpWB5z1AEYJ646
         33Axe3L42Px/05FsSFTSz+QpheWWs14vCSrpt3NQ53LaGuVpBbUupeKuIaILlfXgsvhQ
         QVv980P5eO189Vs0uPEt+U/jt+nHYqy8piyD2dcrlvwvjpUAOvsWjVHPbSSwk+CemaWy
         Q9sw==
X-Forwarded-Encrypted: i=1; AL+hErE/E/I1VnpuYp3Ml5TxnP94mXjVMg4q4kKYZjo1BFTJdSrrhPGOuOYpA3vuoBKs0iCQB2jAcjCY9hTCRtpVh+2PXg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/gd2dIk/ZjWi0CcXch0nPs8C0Hcg6Js+VOlipRdA/qRkra/dBw
	PkRUFUqwTqKdc1dSaKgDMZG9/nRGMy2iS3xQmkPbGO1mBsLYItQvKqSYDlhv+vJ3zjo=
X-Gm-Gg: AZFdTZdS+df1yAkIDlKhFULaNaIF3XSL1Uww8xdasU5PDfJUoZVHxbevlBWuqHGGH2r
	tmK3aeZOjzFU9yKkzfdMa/IXij7/rVU2PqoRPoRT8J1/Vu1XsyZMVDpsbTApkhhT2YvhRi8QOR6
	DGZqlXZ9Lm3eXmY8pzTpq7mnVtEf4n/UYvRDpl0eydmsGCIKOk8MtflnuevQ5tSj6vt97Yi3fKl
	ATNaW9+V+crtQkwLlOxcCfkkoBGJNiVhA1MbcVrJ4bo2OpwqjnfCkQJc9qExsan9hcGxvGDJwvx
	FnBu/G2ONuWCC0A5qazXvr2sEOeeJ/YIGFZuCmezUyS2kkor4k6nOi9e/vl0YefSrEg29jIImOB
	f3G/azFhDU3QrQQ/QB0DcqKtbmXax8Sddte8MxPbT7PCYsMPSz2CZU0tNvs4ACoo+IqcVf9sWSB
	h0PDBSVx/3nfot0tM/YK9kPBC1ojW83QT6uMX1cAsbzRsd59fq8pQAC5iA7jsNInu2GRu+yxboq
	5rqFLFz+3ycT3YzsP4WIcvmfvC0srhDO9VR41iCoCUDQ0KL8CjdfMgbDbiNGyF4Zblh2cNqPekI
	r1Fpcx/YzEK2Q1aTVxo3x5rL8SnOZZxkq0YQ0TDsOkJBMCINXhWhkoJQKShpIJMjsFPwOAckyhc
	/MKKEpqzSEqKmf3KeT201cBZtfQinftcCMuhTBbs=
X-Received: by 2002:a17:907:7813:b0:c51:369a:4263 with SMTP id a640c23a62f3a-c564b36c68amr185150266b.10.1797349467919;
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:15 +0000
Subject: [PATCH 05/11] mfd: sec: Add compatibles to s2mpg1x meter cells
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-s2mpg1x-odpm-v1-5-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

The meter cells of the S2MPG10 and S2MPG11 are created by name only.
The resulting platform devices have no firmware node, so a driver can
not find the measurement channels described in DT.

Create the cells with their compatible, so that the MFD core assigns
the matching DT child node to them.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-common.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/sec-common.c b/drivers/mfd/sec-common.c
index f8525645c730..303ef1884bab 100644
--- a/drivers/mfd/sec-common.c
+++ b/drivers/mfd/sec-common.c
@@ -43,7 +43,7 @@ static const struct resource s2mpg10_rtc_resources[] = {
 };
 
 static const struct mfd_cell s2mpg10_devs[] = {
-	MFD_CELL_NAME("s2mpg10-meter"),
+	MFD_CELL_OF("s2mpg10-meter", NULL, NULL, 0, 0, "samsung,s2mpg10-meter"),
 	MFD_CELL_NAME("s2mpg10-regulator"),
 	MFD_CELL_RES("s2mpg10-rtc", s2mpg10_rtc_resources),
 	MFD_CELL_OF("s2mpg10-clk", NULL, NULL, 0, 0, "samsung,s2mpg10-clk"),
@@ -51,7 +51,7 @@ static const struct mfd_cell s2mpg10_devs[] = {
 };
 
 static const struct mfd_cell s2mpg11_devs[] = {
-	MFD_CELL_NAME("s2mpg11-meter"),
+	MFD_CELL_OF("s2mpg11-meter", NULL, NULL, 0, 0, "samsung,s2mpg11-meter"),
 	MFD_CELL_NAME("s2mpg11-regulator"),
 	MFD_CELL_OF("s2mpg11-gpio", NULL, NULL, 0, 0, "samsung,s2mpg11-gpio"),
 };

-- 
2.56.1.987.g2ec0ab4260-goog

