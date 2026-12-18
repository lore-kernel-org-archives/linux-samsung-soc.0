Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607307;
	b=VtmiP5bz2xqamK6yQc9NvOrbl6Yx+xLRAM4Uxl9DN+AkiWHNh1+p94xt5DdIgeULV9Hx
	 MLdJgU1c2ZeOdkX64bziIReEZH6jwhy8EMBCHb+t1Co827ohA16pUq2q0HRxRKxUrAy9Z
	 B7kO9qR8z1N/XkUmRqXo+CpXhdnAh9q2POOzw+A68WFsjum0aikF3UyDK9u7HSp8BK8gs
	 LiI1krz7geICNfBl/gvbCZcWmG2zGkgmtk3zW5TzhIhkEUMekK4KZUSgAes41vaDHxTWL
	 nSzPU2T6gOiNGTvyOmdzf8RvlgYSfwMwooSmeviOnvvgXxvcy1OOAg6oHYvAF8vdfxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pC66qeZrV4iAXVnLl6tZAI8Gka33YH1Q56onGp1UP7s=;
	b=VhXu6Jha/HO8hpaI10LJBy6i5rcXpF1FT0J2T5vNug5eHqkpvlJa+E1+jdvbI5uJFPL8
	 bFimjc6QYxTMUKE3srlEt8ME9jOIuIRKbres6EGae3G3+eAesZgWAs87jmcPVO66l7HHK
	 pd+c0loUJRKlHeaUnNEi7tCHdlwIM0jd+8opVi5P3GE32C3j2KORQlaeRNF2gL8oGPsq8
	 RN6R2hwZVPVVabHMLu5hKZ0cksNcS+eSG1DVUuwFlqAlNJPnS7HAOIPw9IksUEO/Dao2A
	 LxEhrqQFbTTxba1RW70GLQbR7fKy3lhZxNHeQfDUqJq/PBi+B48nrHZOXMfUSBJLkUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FfpVWyZx;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02B5606A6AC
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 15:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C02B5606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FfpVWyZx
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so19323795e9.0
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 07:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797607305; x=1798212105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pC66qeZrV4iAXVnLl6tZAI8Gka33YH1Q56onGp1UP7s=;
        b=FfpVWyZx9GdvFYRHo0ra6t+1wzEFdqekUh+X9a6K9PMJBJzZjiv0zm6oZ4LbBCZwwf
         TkiLL1WpJDyJUIAqcevW2XG61jA8t24PNOS4rAklgvMtsixIHJgzbUNmRloY/WPNNzXB
         paohWp27VsBE1K9aF7/M4ymAUg9vghcHfBzM4Q9+fC+uh5Pe7tsYA4YDb3kicFwuCz8p
         RE7unmmFVuxKL8/qPvgdeyt02y8l/EJMS2hzi54gwu8dmb6reF7ufsO4x7bpHyo61eaZ
         jAvSToiU9n2kyUW1xXaP1zar4kIInGPM2Qde+eV0JCFkcVZh0y/+R9lAIekZ3dljVzpW
         46kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607305; x=1798212105;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pC66qeZrV4iAXVnLl6tZAI8Gka33YH1Q56onGp1UP7s=;
        b=JcrUnjUkoSKZg0wGHYpyuomzbiBEMFy7prQQvDKuS1Q35Q3lr84CGv2hJpLtV1NqKM
         +JVsXSiB54EcL7jaiDFBiVq4qOHyScWcDExI1cSt6QXIa4a9YtQv5UZeEX7J49iRutXE
         JzqB19SDTiOaDBsdF23pzdWluzp9qcQfZ/Wq7tBhirS16U3tG38rXh7L/aid2kY+uwjy
         2XBgEOMv0X6O56av3fvHIAGIxSxaqts5iCXnByuPw8quLJTOprnuhq/QHg9UJnMmNY2k
         +pw7PIxyzu83WAy7kjcTAjdFLf0Cq0SMHa4Zgy1Up6kvDZlln6PAojW7IsLv1uwkHoiD
         sKZw==
X-Forwarded-Encrypted: i=1; AL+hErFfy4maH1Rd1LTuRyALFikCtXP/3uSrUkLmQ6ZK4UlOiHjl4qEy5/t7tn4bfzuKnq67jq2AOIfzOZuCTVgZOJWMQQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGoBjdKh7TGPtm2KQZ+iXTMc7syorYk+ANeNUgmPx2nXrxe88jj
	i1t7k6QwYmqRdru8AL0/P3GSWkQVrm0qHdN6mIagZkPOlTnF3z/V57Zzob3vncL+o+9kCGGqeHy
	UNupNm4w=
X-Gm-Gg: AZFdTZcbf2NTd81fqDzTKlkRkLerYZLLWYCUeijUOrcMGdEADdZMOH9Zvo9TEYq6aDx
	AvIq2HIvuA/x2JltyPYD3pCyy4TEVInCBLsL2bop0CVOD5U8w2cjorN0X5/oAhgY0Ak2ekPgjgu
	RS1LfZq/MB38XNLorRJlKBCT74mO5jJVj8KLEfYHJKv4FTDK7afLY+rbKB0UM36S/Ws/BMZKaZB
	hTGZHTRZvokXwHyQEXFbkarcz4UaJuWMj73qtVqbCc5JsogYJxA5UsJ2lXZVTeor7bpG6XspTh4
	Avu6+P8U/a0YwJzXVbiYC7mJeWEiGQ0kCcBxBz6SHHeNM+rilJOg5pH1MAPvS94XRVpgVKLn4dZ
	lQ9oSUycKqkMVhRsx6VR/YH+8OKl00r0CU+uaHmcYOyIRHXCuPo5jqJahzBFLdBE6zDi03BEBIe
	SOr1VQwiraX8jMYCoNgNDEpaNobTaQKWgs5YgM52hqU2miNKcB2wvUfbSU+zNBfHVqJSNZywYHH
	NKBfkByFYpmaBkT7U57YZVUI2yXF2m0Yb9+PBFHXF+bhxqCjwG8ETR5fUYFRSzplYicgfpetKsR
	0FqfkOPTLjuXjoMdv8QfWQ6lOcUL4k5/3q+EBuIttOIruKMYj6XyuFK3hsDX
X-Received: by 2002:a05:600c:e551:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bd9e0dabf2mr79732975e9.28.1797607305138;
        Fri, 18 Dec 2026 07:21:45 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm1731265e9.3.2026.12.18.07.21.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:21:44 -0800 (PST)
Message-ID: <6528ab06-81d4-4970-863c-726b53faaa63@linaro.org>
Date: Fri, 18 Dec 2026 17:21:42 +0200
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
Subject: Re: [PATCH v4 6/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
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
 <20261215-b4-acpm-tmu-irq-storm-v4-6-46402d9fa4d8@linaro.org>
 <a5645267-475d-4a78-886b-8d4b26f6d6a1@linaro.org>
 <0d7109ec56bbbdf465c28b032f89f11e22de96a3.camel@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <0d7109ec56bbbdf465c28b032f89f11e22de96a3.camel@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/18/26 3:57 PM, André Draszik wrote:
> I'd like to keep patch 7 simple with FALL[0] armed for v5.

sounds good.
