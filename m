Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293701;
	b=sT/g8C4vFSXnxl7GRPn1AOf5s6PNbkEZMcpDqYy4PubOq6TKRLHVkBi070vTjnscK3m5
	 noq4OxXz28fP+4WNQuxb3uoo7kA8Bbua5p1C4Z6F77fayojraw9i4qw5vexpAqv5vGpGl
	 M7navjs4xJNRuSE/E0OCS6ZTVGE3Y6+sGV1AoFyiqhQCQfCOxWFF5t+z9Pe7DGGdFcUwf
	 mufDUkp5MB4e7TiKQtD4sJhOmjh1NkIRf7UMJ5v8jsRDDc5Q0Xvi0DMk0YY0KHNjhBZWd
	 yr3zsJ3RwWuqsZu0vV/tR6CH9eEkLJoGJTz4x6E37Kg67oOvcnsAJZWwggK5ahVfBmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=baPHAUVn105IsuTimJ1w9BpmOZR7M38wctrS7SDWUmY=;
	b=FhDAEpPub8UT+vnrAvnWY/QhYbr+JYPDKSggtF9L3SF0t8vv35lkN3U3FRZm/2Yq1EO8
	 4QFRonsj3qBlHopDcdwWI6sLGpreVWxqdrn43Yp8OvSIAUMhsvt6MqMUJXk1NOOsrh94a
	 FRzEDADtIsiX2DIuCv2YgNerjkAwTvm310WqPeLg+5N3NTYZmZILQqnIzEQ41RVZLfzk3
	 7i6tKcETQMfpIm0JWW5fDC6MAGpsF+HatxJjSHNO2smkDGS80FIJdeESXtRhtDxVREt7L
	 Oyc8/UrOYZhvk/kjc216sM04uav/6orTmS+dqZqUQS2flwG1r5AxD2eSIWOC44/txTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VV56OlWJ;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A1B606A32D
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 10:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70A1B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VV56OlWJ
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso478438f8f.1
        for <linux-samsung-soc@vger.kernel.org>; Thu, 03 Dec 2026 02:28:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796293700; x=1796898500; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=baPHAUVn105IsuTimJ1w9BpmOZR7M38wctrS7SDWUmY=;
        b=VV56OlWJpkTDetRL3dvPmM/CPQzEuV4Inh1pLSVJN7I0AvbZJPwYaFtLJd5+qtuP/o
         R3N0qt6IGjS6JN9JujIXyw0wcxMpLVf52wsVk357AjJMCPA2Dc6ZBGL+4bpUQ9snkIKo
         BYjSjRDV4xvGtTjQAmSD1qTwSXBafAWDGzjRicbiccGSIDVQemiALGau7fn3qmTNeVBz
         aiWw5cxE0rs55U/jM4ek6HvIzlc8EMr02YJHr94UP50EjWRslzKM6ullfjdHvjyFSoGj
         kMgiryB9ozG4wacNRpvnfN2eWJqz8LjbRtA4IHZthh3I+LVcKNtRdoQz0hl2xTYfFyVN
         TkqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293700; x=1796898500;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=baPHAUVn105IsuTimJ1w9BpmOZR7M38wctrS7SDWUmY=;
        b=zhNOByYoRofrSe6V3zFzGOjrW7UU/CqJKsgyVymLLNuwN7PaDCeQSMxQyRYSumi35z
         GorKh7Ob6ahHDinlLnoibbuF6Xrqf2Ao1miK8lnZ9C+vne72AIZ1es13ZazOCZZVrdO0
         X7x33fNVMGlT440XQq66wD9iKJUHX+orD00GVX9TBZ4/23oqgKujz362LLidj6DHcKDA
         ZfucfaO83m9mA594WxVCBNPAtUlHiG/rGl71M/GKc4CZUU/x9UbFoWwZHiLV99H2aFPY
         AdCW2UZjNUh4OylKQ/6hPDzl6G0ujjN6selypZG5IQfExTQ2B0ew2vZt3ZYEk+ZzvTMc
         +ihw==
X-Forwarded-Encrypted: i=1; AL+hErHFTQVW1Gp12j/Oz3cN8ye/mqob/vc1z0RrN3V056dX5PmDGgO4Li2kjcDgs/VTnKHOfBuYW1q+KLnjaxLWTKAnkg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+m5EcklKu3qrLiZVC/agfA0DAAqNv9wxE0SzxzlJp5bopmM4me
	cy+YL/WnZC446vSE+liAWkJSmgQ/2Ri7TqV5ll966inJg19hkd8QaVMBpOfvSb0YhJE=
X-Gm-Gg: AZFdTZexccFT7qDtarRmFqSRIUsI/gsKOtt3yVe5f4jpWPEvSs9cMonvzwfH3fOMbFZ
	DrGWws/EkzNFHIw+rbiADwOSXNtW8mp96AwFASBmDKZV7fzH0RkxuEl6iGpEWzYVExxyWRxRdCb
	qsAQpnFufijMf4x/dovb0E0UGqoaAZ02XyAIAuLn9n2n4yCN1ur+cDg/rCrv22QivlTHYXORDpo
	nJM8ZkIdBkemWVVFDJWq3r9S2Xo8XHASj4AFOkJnOAiJSb5GcG8tGv9ZrLvG+rA4GAYFT3/4lVv
	86AoCnnjH8G8Le2hlQAh7HSdhmEjJrWL15KfFIJaxm0iEGv4R70QOTHOinfBqU4KO+Ym/W9zhuY
	KO+3ZefMLyTpwoEpA0wHGxpl6zjbTdjwZSoRyp9gl7TEqPYf4oV+ojHpMdOWtV0sRFilLo96d1v
	QGqhlzPBmZvngvq7vqo81Yv2TI2BhudXJ1pg7IhlFt24es148wLhnaRBY5Pyo7SgsAzWF3nKrbg
	zJFsEbtGG3lYEm1BkoAvmeTXmeV8MMKQoCvh5Mto7YpVNBpprsDWloyWQNHleOhahGFiy0fp0YC
	4WAH+jqq+HCXxRYXRjEjtZZrlreLL3a/kg==
X-Received: by 2002:a5d:64c9:0:b0:4cf:f441:d72d with SMTP id ffacd0b85a97d-4cff441d8d3mr2272349f8f.9.1796293699937;
        Thu, 03 Dec 2026 02:28:19 -0800 (PST)
Received: from draszik.lan ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cea296f852sm5237882f8f.59.2026.12.03.02.28.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:28:19 -0800 (PST)
Message-ID: <9b9d07921a05c8520fc53552f7c59ed6f7d8c2ac.camel@linaro.org>
Subject: Re: [PATCH v2 2/7] Input: s6sy761 - split into core and I2C modules
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Lukas Timmermann <lukas@timmermann.space>, Lukas Timmermann
	 <foss@timmermann.space>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Peter Griffin	 <peter.griffin@linaro.org>, Tudor Ambarus
 <tudor.ambarus@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>
Date: Thu, 03 Dec 2026 10:28:38 +0000
In-Reply-To: <65f2dbe8-b582-4e84-bced-7fe02bb56938@timmermann.space>
References: 
	<20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
	 <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>
	 <awz3XATT4k0l4T0Z@google.com>
	 <ff91db46fb6a98d3f600f1e7553d544416318554.camel@linaro.org>
	 <65f2dbe8-b582-4e84-bced-7fe02bb56938@timmermann.space>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Lukas,

On Wed, 2026-12-02 at 19:15 +0100, Lukas Timmermann wrote:
> At first, I tried to do this patch with regmap as I thought it would be=
=20
> cleaner. But the touchscreen isn't really register based but works on=20
> single commands. As far as I understood it, regmap has features like=20
> caching, bitwise operations and handles IRQs in conjunction with=20
> registers.

REGCACHE_NONE is the default, and custom framed SPI protocols already use
devm_regmap_init() with custom  .read/.write callbacks, e.g.
drivers/input/touchscreen/goodix_berlin_spi.c paired with
devm_regmap_init_i2c() in drivers/input/touchscreen/goodix_berlin_i2c.c

> So on second thought I kept the transport code and just did=20
> the split.
>=20
> But I have to say I'm still learning when it comes to kernel=20
> development, so any advice is always welcome. :-)

Regmap is great, as you get tracing and locking and debugfs for free
and it's a nice abstraction and you should be able to get rid of the
manual I2C transfer code in this driver.

It looks doable - you could do something like regmap + a separate
cmd(dev, u8) callback (like drivers/input/touchscreen/tsc200[45].c) to
allow for the 0-byte payloads (SENSE_ON|OFF) and custom SPI .read/.write
for the framing (like drivers/input/touchscreen/goodix_berlin_spi.c)

That would reuse devm_regmap_init_i2c() and regmap locking/tracing for all
data transfers (except the 0-byte payload).



Cheers,
Andre'
