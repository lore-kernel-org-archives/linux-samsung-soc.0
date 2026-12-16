Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421426;
	b=KdPKQj16kFKbKIw4k7IBCWFWTlvj+6xnm3PZaGOVPwS+8o9rngDHG/WvXU7MR7zODuQd
	 2cZe3Es6WIJ22iuCbo1uI9mHW+C+s2krfVPMJfAGqXYo/N4QO7r8Vw66aIltrpGpRaUh4
	 sXHpN9bO1zu58zCKc1BhxaUC4zgkxHL6SBYnTq/96yukzimhqUZYjZwIoJmdYq/YWjV8h
	 1XAOcFN/m85Fk5WcLQHuRNyJoU7CCyKJZvBlZpw2vD+N0uB8B02PnusuIOBQTaDqEPpYl
	 XLquatvFiDxuxloJ7pKVQyt1mLfZVk4Egj6Ke7tBZcbxPudIcVNKH3DmTbeG/70KqOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nvbXokpkANcw3JYxBu2Rm4lAge8ef8I9FlkzJSb23as=;
	b=A42tPtPD2sSE3mdPYO3MiL7S7t41/5CkZO70ueZaWeznNn/ug1UjfZ53tlfWKB12IEgA
	 dVyxtGpWF1tWCn2tpYYIAi/mQ73JS072/+LHi6bQZYpAeFXajxWNuR2SfvoBOGfc0eFwP
	 XKhGgmkqYHb2egIrl58QTovK5u5XlMnrSGt+PcQnNsnDViKeSHPSAJNcUJqaQtldamaUk
	 PPbiw1ghiXFFLETlDS2CXmSVyjV9bncT90M/OOQ8IoufydSWjiwIxqUdgoY0uziiuCzXR
	 ufNgXndUn6BRuCxdQ0sl++40XuuXn55dMUOTs6Sa9xUVcMQRA0WzOLCRiVZ6i4TMESw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IdebG6Ml;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01997606A322
	for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 11:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01997606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IdebG6Ml
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-491846221ffso1323324f8f.3
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 03:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797421424; x=1798026224; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nvbXokpkANcw3JYxBu2Rm4lAge8ef8I9FlkzJSb23as=;
        b=IdebG6Mljv0NE6DGiZU4h3KZmZIZ4f97B7KCApy6p6M3CPAHA2HSEFobNSJ5tSKDLa
         5nECa5wDTVrt2tRDbqE2jYT61uYLGX9RkHQ2JdEeTFj4eJclnP2WfLI7HacHEw3qwWuU
         bvKy5A8eVtk6nnaFCz4gPMFiptVAAIo8KCDP1P62nz/4sRJdY3KDZAzADEDy+CClbHvF
         sgZK9B65wuuAzby2tUrkjymH/ZHU7vHjwjEZ8rCwu08jpvj1Vg2xgEjx+IolYoZU7Svb
         mMnTfQ/80Qz7+V40dEENaMNfcbWrbN+AcuhrI1RdRWq48sIFB8aWZ3CMcQruzkz39o6N
         wnqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421424; x=1798026224;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nvbXokpkANcw3JYxBu2Rm4lAge8ef8I9FlkzJSb23as=;
        b=ajHn+jE15n6iDEBgmz96maG/n24FaCpaWuhS7BVt6q46TEvMwoEMoP9Jx+kQEsr026
         M7UulHcLfXUlGtMN0WKq8VhErO0Htgp20WtW6yaSJw9x0VB5cdH2HHjjGM0R3KgiMbLu
         jpVompn5ObLEp1TiAbsMqgEQHrcJ4Jj3ocyaW+u8BbQdOVRqoefyqBtLwslDCYhWuFb2
         TCgk39p/DlAGjBoZXs4te7EaeMwZwPrIbdXnDsOQ4VLD3Gxl7HxZpf1JZHrGSDVhC0/w
         NVDto8gF2iWgR1H5otlZqURos/nhZUQac6poEEnVfqOQAius/xtHXqph9vBJ2iH8BzvC
         ZTaQ==
X-Forwarded-Encrypted: i=1; AL+hErE86dpE6HjhAa3o7SOZ11/O8wkbx9YmCE+QvshsMgI1j4tiLPJEcswLznHSmWOUME0NoNkSeVV2D2MKYXx8GKK1Lg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGBEZ+RwyxAv4DkcpxETmy9VlwscJvofAyNCfWQAD4rNZTZoeaO
	vuVUvOptajuQMtFXrlL4Uwz9yk8IQOq15tcyAUsOBNjOyetXXUGJbGzWUIWhLKpoYQRTa8yqskT
	hidI9dLc=
X-Gm-Gg: AZFdTZdCGZ2pYv2o/sS3AZDBA3Uc0a2l8FyJUhoiVVZbeYpYZ5+z/eqezsybcEcwRpG
	iputpytlFC0zNHs6gF6Jty6L/YY5CtWLbBb+KzYUI+Qe/laAlO49UxCbaf2jbhg0YSpJ1mu1/Vl
	6+wN6wtlDdb+nnnVFe0390peF4z+9iRHZIuNYwpyc5VsftxJaCX83HWrcqh8GCRjhlN82TBYeLc
	3QUHQma9rnmFIqGyd2DAicbb58TXmYqj5VW8Nuozh5r+PlcGVCoqRraBqRp2B/Ias9fUvvGhlMg
	+AQTemXGsoNtGA56kkQJ8MhgpZhhBFMPVVpxAwF1czZc5ieFUzgPDFsphNNTmUKQdOa+Bx4Ra7p
	KjbZJTmZTAL+dULoaL4pRUD9LqeXylbVlx26LCCAG393WppTHwNez4A416GRfb1Oz0X+VJ7xfqw
	pSFOnyDOKX2jdHZChQ3JHnfVHViY3eYpe+YZotKCfEiAeWC+C+/JzwxBXTPawrXFKREJq1jPkjE
	At1zgxOzsK+r+bQpxb2kmAgm4zTYWAKCnxYB6kI8gnKjxzI82JZ5Zesy2VgVkpqtWbE/QXmXx2B
	+j86Dro/NbNgWPXBQjm1vvuK1fRXLpKHDOBPtuk7BhIJ6hbQOWbGoNADihaZCVPP60CVguzhmL6
	dE1Kd
X-Received: by 2002:a05:6000:4b1a:b0:4a6:d298:8328 with SMTP id ffacd0b85a97d-4ea5cea91a0mr4767218f8f.54.1797421424333;
        Wed, 16 Dec 2026 03:43:44 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm4626922f8f.43.2026.12.16.03.43.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:43:43 -0800 (PST)
Message-ID: <e2b7bf5b-1abe-4625-a574-c2dd7e51df40@linaro.org>
Date: Wed, 16 Dec 2026 13:43:41 +0200
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 5/7] thermal/drivers/samsung: acpm-tmu: OR pending bits
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-5-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-5-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

 
> -static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
> +static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)

nit: now that it returns the bits, acpm_tmu_get_and_clear_pending_irq()
would say so


>  {
>  	struct acpm_tmu_priv *priv = sensor->priv;
>  	const struct acpm_tmu_ops *ops = &priv->handle->ops->tmu;
>  	unsigned long mask = sensor->group->mask;
> -	bool pending_irq = false;
> +	u32 pending = 0;
>  	int i, ret;
>  	u32 val;
>  
> @@ -433,16 +433,13 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
>  	for_each_set_bit(i, &mask, EXYNOS_TMU_SENSORS_MAX_COUNT) {
>  		ret = regmap_field_read(priv->regmap_fields[i], &val);
>  		if (ret)
> -			return false;
> +			return 0;
>  
> -		if (val) {
> -			pending_irq = true;
> -			break;
> -		}
> +		pending |= val;
>  	}
>  
> -	if (!pending_irq)
> -		return false;
> +	if (!pending)
> +		return 0;
>  
>  	ret = ops->clear_tz_irq(priv->handle, priv->mbox_chan_id,
>  				sensor->group->id);
> @@ -450,10 +447,10 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
>  		dev_err_ratelimited(priv->dev,
>  				    "Sensor %u: failed to clear IRQ (%d)\n",
>  				    sensor->group->id, ret);
> -		return false;
> +		return 0;

nit: if the clear fails, the bits are still pending, but returning 0
makes the handler return IRQ_NONE. The level IRQ refires and retries,
which is fine for a one-off failure, but repeated failures get the
line disabled as spurious.

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
