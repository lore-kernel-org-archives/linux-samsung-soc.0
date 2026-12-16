Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419820;
	b=cwZzPwivMl2zlN6WcyXqjNfa7YkgXfCsCfGMIE2anKsP5IE4xNerWg2vGL6jlJ3uzZtF
	 cuYwOpq+xLawIiNM3zyKNppPjoj8p2v3rYmf6GSsWUVmsXRYR+lTMOzecP9pL3W5AR2Y7
	 mrlI4OArnjPXkGWYfS4KVZVUzUHhigxo8owhzS+NLD8tbcGsjUf9dugW5QDqBbxvu9YP7
	 xE++RQ0yL579yWiXJmoZtkCefZaps7nh+BcnkG9osWXqx4wxCyAdy6nR3BtsSP7lKxL7D
	 0Xtd8UP5/FqDd4ac0eMT34yjsnktZHoe1SWAHc1XUAlFnTyYyPOSqwmcZwey866ZrTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZCYBuo9dfKD9FKTTmsDOgDa5NmMqpHQYnSVGfFvhsEw=;
	b=3UQQ2B3CHqC0ETKkfOjdlqRGedYsEFlU6Xf7TJ6CqMkZl3xQxJWQX0NildKPvX130LGh
	 MsJ6GOsFhyR9/3uVjIKEKnWoW5EdO2SR8OCPeiCmLVGkS1wEuYEfCDiMEhruWlP9rMdxP
	 vEBycXgdd+9csvKTS22gfuWmXdhDABzsmpTnCUN5lbsuC+3n5SKernYPnjSW7iMNCav5c
	 vUKfroUXOZgsfUssF4mXXkbAgphJFfK+GEcb3WSBOGUUSzX/vX4Yu+5l50YqiaWV/P9rY
	 t5In4/lg5lzA9oleBw0zxNx+orWY4cuz1XZ6XWG0hLiRqp/t1ciiXYX69U6tB6hH1kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="yYtH/kfS";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F70606A321
	for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 11:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79F70606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yYtH/kfS
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so15943605e9.2
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 03:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797419819; x=1798024619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCYBuo9dfKD9FKTTmsDOgDa5NmMqpHQYnSVGfFvhsEw=;
        b=yYtH/kfS9vNVgT6yqJpoHG5CjAqM7X7SH4zca9RUz2JgKiAd+zBTQe2C7zirwQGvio
         UC7hYo7Fp6Zqhw1XBQ+Wmy42400m+tfpEsiRBxv//avDveMyAvcp+v0PiSMPMP4BGePf
         hPRARBKg7pEwqXR/Np++fMAuJZ/MVsJkVXbYnRQJWCd7ByG1PxMwf9CfEQObyu4TPPih
         JYRGICY7G7hopFvqPnwMewK/L/bjSZiAxCpqOsPww1fVlpHh0Jg5a9zRNiKCAWagDhRL
         jK0NYFpTy2UlEw9r1f1JYwYf8QPikk30Fvpz6fOPwqVM4KbDKXH/UQEAJlmumwtOVoxP
         IoYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419819; x=1798024619;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCYBuo9dfKD9FKTTmsDOgDa5NmMqpHQYnSVGfFvhsEw=;
        b=NOltpqlsWyNxQ/q/LNXgnWZafMdYXaHHPtRtfyf4WRQmE3TWUJagKG4JcEe81g/gQm
         JfJMwjpIQn7MzbbHnbJkv3UItgIi8G3+8YW2lddS5PBvJw0NXmoWvO3x6trPQfe8eCDh
         g9S0QbXTum7qpOwlkHYtRgL9eWxhO9kV2gxpXJ4hXIeO5JS0ia9HZj+YMc3ckUTCEW+K
         wnB+56VzIRR0ZRDnoi19vU9CsDKjCH7D40cGoHRvTQJ4YyaciplFCAJOYHOH92KU279H
         YKYXyJ19bq33/jMyute/N6gNNtznzBUakVuCrb+8kMj7wzfM2Sg4ALIj9f7/+1v7lpur
         0aQg==
X-Forwarded-Encrypted: i=1; AL+hErHVoPHsrm+R0kBj8bc2eQ7AxKPXptOs77hLIizHUk6SZ0LVet80VZwbEODewbC2pNTNlYtTI7xdkrZF5OX3e6u1Jg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGkePNQD3T8HloZyuGx/5l5/GY1r3nyWMRp559XpVRmpToiw24p
	9Y7+VPbB5K9Bvm6ZXc7R+J8tW94E9xm4p1yhxUTGxjI8WQo+783uCfqWBrNXL2OW3aI=
X-Gm-Gg: AZFdTZfr1ON1Vo8cyXHf2rtHcid0qTnAQbdjBBKOoX3sw1Mo395gWhTTCVxfRy1YTOQ
	vLzMNoTF8Yk+X+9gAmvZvs52TVgLScMohYSx8L91TObJxsKLwq2l4bfQkv0h/U75ysnh0jtDywr
	SFEY4Qk5Cc3g/UUTzsarGDFl7FhpPyIVAzAJTD1usEzDDV6l0ho38hEQe7yMOh1XEl1FKttVuk8
	K4sBJni4dyyuN9iFTDIZgAj63Z5ggrCO8Ihu5FuC52gO/LsBKbDmu7p1HIYdxV4073slMqMKSVQ
	/MeUKnzvc9swT7sWiIv6D6+7LQ+EzTYm2YaKIN+ww5DneWzWE5qJ0cBAeHlPUUUGbiyhP0NOqEU
	ZfHhAaISdSDI+n/9XdCXxYZfObtnTN1WvkKAU0QdRNQr4Wfhgbbfx/1TThrndfG5MUmVFT8c1h6
	nZMDWcIgUe9rAdAW5Yfg2L4zrbpWgEtqWWEJfyc68zFo58G0JrNlQBWARou3TabmGQMv173kDgW
	najsNg0z2xl2fLm6/hPUyOiqdsxNZpSKh9u15/IdZHV7NGfHhPEgeock4e8qRtSBfPf5s4tdlys
	0Am/AlnckI7xamVosr/aCH+xrfXvwMtMwrWxlvpZRs0rWO5SOC8E99KDN2VY
X-Received: by 2002:a05:600c:628c:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bd9348e6b8mr36546535e9.1.1797419818630;
        Wed, 16 Dec 2026 03:16:58 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm108700965e9.4.2026.12.16.03.16.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:16:58 -0800 (PST)
Message-ID: <5cd93d0d-4d3f-4ece-be36-63a83aa4883c@linaro.org>
Date: Wed, 16 Dec 2026 13:16:54 +0200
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
Subject: Re: [PATCH v4 4/7] thermal/drivers/samsung: acpm-tmu: add
 .get_trend()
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
 linux-kernel@vger.kernel.org, stable+noautosel@kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-4-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-4-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


> +	bool enabled;

nit: unrelated change

>  struct acpm_tmu_priv {
> @@ -230,6 +231,30 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
>  		return ret;
>  
>  	*temp = acpm_temp * MILLIDEGREE_PER_DEGREE;
> +	sensor->temp = *temp;
> +
> +	return 0;
> +}
> +
> +static int acpm_tmu_get_trend(struct thermal_zone_device *tz,
> +			      const struct thermal_trip *trip,
> +			      enum thermal_trend *trend)
> +{
> +	struct acpm_tmu_sensor *sensor = thermal_zone_device_priv(tz);
> +
> +	if (sensor->temp == THERMAL_TEMP_INVALID)
> +		return -EINVAL;
nit: the THERMAL_TEMP_INVALID check can't trigger, since step_wise only
runs after a successful .get_temp() in the same tz->lock section. Fine
to keep as a guard.

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
