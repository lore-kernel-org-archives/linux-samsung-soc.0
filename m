Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266036;
	b=4e7GA/ifoskXJLbggTksDWT+xK1TDfNPOD/GGtm/y5/aJIkuKmvsRVjkza/omw0whPMO
	 80XvvbP3hDFalK9+Kt1k41oNAZTO7W5KefyTw2Sqqyf8IElUYgL1l0flxIP27tYVZ/p9K
	 4BpaBQToOE5m5TiRiFaFLmJ0odwAHLlYUp8gG5zhCLLnpJJc0aLUVwocPF7QAVWResTdS
	 lcxYLnc9aNzqEb7wsPFkGho4oDGxmKwBV1YeDKR+XPviMYxZmQIbsYVjMvxE9eT+Jmqwg
	 Xka3m9/Z1PMt0QyarZc/NjM4nmDGeZEN/R5/hMvk+MhR89HKM43zcxaI++YD7Vktd4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yyfk8X7hQAsUD9G+4fe4CzUE4boCyIRsCV8/4Z21Gnc=;
	b=d7M67M1cWFYTdPjrAHchf565BTxsS9WMQxbAQw2SOlb5xBzffS/SluiLKdrjHigxgyaN
	 R/DRn/+qFGUXUduEmQ+Q+A5TE7hsoL1fzLjAbPW2YZW7d+VNqqMlO2piCHD+P/Dj1CeU1
	 IUcCfTaQZPMrtvjQQJb+PzFbqPaBy2SaaiQS/SNXZKS7nNgGnpgTbJ7Ce9MbN/7RfFIZs
	 ArRPAWFo494Kd+b5hI8akwhaEkR93QVIiVEr+HL+B9sN85XHPBESj6YvfGcqFM1FJQlRt
	 1H1u3NyHfBtJkSazkjQ8v5JH1DWTStDU1AUKbSnYQ4LyNVL7bs56yQS+hkMxQXKI3uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f7W08Xcy;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79C61606A32C
	for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 16:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79C61606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f7W08Xcy
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a357b1c649so2123394f8f.3
        for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 08:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797266035; x=1797870835; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yyfk8X7hQAsUD9G+4fe4CzUE4boCyIRsCV8/4Z21Gnc=;
        b=f7W08XcyyGRjbg0uH3Htfz7Clv5yKxDvrRQjFWhozQktLfsJwvh9W5n/+FOkrOiTho
         UlKlm/SYDluedZG6JjyBNRoQAVGnQmBQeN6URK+9fL+iw9IUu/7zUFRcaq+MAO94XiTc
         tuP1qRsd48QhlyobVWKf/qtj2sT30pc07r5XIqnDgx3CCRfjpuZyZJ9oHnjI7AHSEJWF
         WWDqeoK/5k+Oj3WrjxGfW9511mqkPc61qd5DLDVcZm7itKl0xLHgE+9qAkKLamLmsplS
         cnpz+szlsOn7aUHuSbXls9aPWjr8TOOLQamZZzdbWD3FvtXiiJZQ8osn7pqLhXLjKsTi
         lVsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266035; x=1797870835;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yyfk8X7hQAsUD9G+4fe4CzUE4boCyIRsCV8/4Z21Gnc=;
        b=Te7VhQFukduGdf6lg4kG+P06C4lVvd1mU2PR7GLQXy4brTWrOuHoM3r1xMn4ykcwBj
         Q5SqmUd3LpK1wsg06HoJwO1PiQGgwwKXG/bjnMbYVNT4CCZUq7lR4h8dqd1sSemMoAb9
         57agkoSpUng1VaaVccNiTGYw9KmUUItMkqNffFmy1xQz/Ssrr3SJTsOMCwjQHutGCnry
         gitiXXVLRkSPQnjtjCQkOUEAlHZqPlABzYk8wOAXxa/DOd0hGnMjUHpZHcuAj37SC7QO
         zUvj+KIIwqZPDETDS7JnXqJsbXylXcM2sMUsYezAbJSc2Qck1TEKGc9JvgYaUnPMH0Hw
         LxXQ==
X-Forwarded-Encrypted: i=1; AL+hErFEuzesflDfQQq9ACweD7JIdqwrV8OYOAiWDuAPUYFycsxfJmZ+ladrCCQY2qH/XfAv+MAtMtGay60pyxR3rs/16g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGphBHH5wq9Fut3Z9R5+0ciNnsMGai1bzwDTawtulPHhskWxz8q
	IrEnCsrJhv5MR97teLqkwYzJlwQf0WSjdSnJM2UvdbEXAkv6QLV6sMWSpPLB46+SEP0=
X-Gm-Gg: AZFdTZdYMwIO8Z4+QKvPGtuJ99UBM9JYl6mImoPovpXFfdYYxsFUv0DnDhVi2bP157f
	4C1ACPpg5BocbKfxUgsGa2uYFri2ojvnsukbj9swylykzXCmIVLcpUSt+9H2J3Nk3oT7K5TwL9O
	VEAyzxJkqY7DAUY6sEog/GyBv/JqUbBoE5irZdTcbBGyHD3YAiOikCEryKB7wjBiI/gj6mzmk1n
	on0Iattk1itA0wY7yJsNeAcHc9Keg8Z82O2KYvXvy8r+UbQ3hCbiW5wXClsTuK0fUPCjoSjN1+k
	4fZg7+dpJCN5OalJKLeipdWbO/9Icb+xH/f4oE3TqI8LpT74FUU1MI4JSjrEHXsMsceGzBQa/Hd
	bfQRRGcj/IF0mOrymAJfDpW/h6wAqoMiwAM+XNl6mq0SUEtyo/8MmW4pJpRRzs99gxojCXuDp8r
	yJeLpGoSBj0yxRjd1RkkK5hK2NkgTz3ax69LFkQKfpEPNzU9wS2CcOeCjZEyk/GmKxGNWoXjP/F
	/tb5UjfBufi0IjkVzZBt04b4Aik24zIrOEUZWWbnSI8oVeRva9jc5RngrL3S5MQaF1GUVGAFKko
	/UfrOn/eBLzz56HtNZjSqSEQY7OnCYd99eHzuW6NV32rN6T86ARA7WOx2Gu8
X-Received: by 2002:adf:f948:0:b0:4e0:79db:232d with SMTP id ffacd0b85a97d-4e4e7eb20ecmr9949122f8f.37.1797266034687;
        Mon, 14 Dec 2026 08:33:54 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbc9sm11048805f8f.37.2026.12.14.08.33.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:33:54 -0800 (PST)
Message-ID: <45b969aa-be32-41c5-aec8-fad767fcf46c@linaro.org>
Date: Mon, 14 Dec 2026 18:33:51 +0200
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
Subject: Re: [PATCH v4] arm64: dts: exynos: gs101: raise critical trips
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Peter Griffin <peter.griffin@linaro.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Juan Yescas <jyescas@google.com>,
 kernel-team@android.com, linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261214-b4-gs101-critical-trips-v4-1-83e9ff755291@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261214-b4-gs101-critical-trips-v4-1-83e9ff755291@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
