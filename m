Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531550;
	b=FdSGMMHkKMWHYG6IzhAzGTh3cIK7rnrnLuYE9wUWaFrOZJVUwJwhR1rpTX5if2xUnnGk
	 vlhH6SyXQLuUy9UeRrgUfI/sMujU5pLq/11MLCbOV5LamXnwHb2rxZOqVMQ7mLBrmk3kn
	 levSV/FOdiJS8MsqOrR+gEg8ERi+uoii/Mo4Ez0lAHKxmTMSd3Q/xS30WS2zqtUbTxSzq
	 efEzEXCA/BBcDPxdgZZn+216x3B2iZ3a8EIL/bsBpeXGSZlWDs/GshZV4rA3wiAiAaPGn
	 xtTpYB3G7EOxhPPZMhbFCrMWZjarbVF1//erggxH4UG0RpQaV2iMKivVanQEknJe0Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=8zOnUnzpsTg/sTBfJjz4AtU7vOg9gnqqJ9qJx9qMv3g=;
	b=hHa0ie6vRaRBpMPHH3CVEBrS8YJyiI4UU6Q/EV83r8uPdHjHamgaLqYvg8xBbk4wW0hX
	 r+9B6Xp5DRwxZ8olzMIJUXlK3FTo+fhWY9kp8r4BvX+xOXNuR7MveeSdwoG+edmhOMXVd
	 QtI5e0Sn3ClGk+HdXdsPerUs3oYl/O+9qdXJSvCqO2ELE+tX6+RDhHfz/u17qmr+Lo0ft
	 CStE4BsR0DqAfzx9AuWX/7+aXYb25b+6aAX1Msb0q6DzJZyJKWuRLov5h4q8oh779zng8
	 qPJzb/MRfNOd2yN5or1Lbx5X/6U11l1RkAWllCHo7t3N7ckIafiLL+V2EDqpL5wzahA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b91rqals;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31552606A31D
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 18:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31552606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b91rqals
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so12029265e9.1
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 10:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797531547; x=1798136347; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8zOnUnzpsTg/sTBfJjz4AtU7vOg9gnqqJ9qJx9qMv3g=;
        b=b91rqalsPnYj5zgBG3e42eQocaGfLna/CR/m3NUBa5JWgLgusso3fH36Odwn7M+OL6
         S52NBCxSMms065dWsI5Rk5ILL0E9PeCDscKhm800yIsK5LX4O9OxsCjpF6l1IAUK8KYt
         JpynMtGbMqDFt0DzhjrH6t+s47Ngx5CMJH/m/IqmLbYqVrakyR8Ra99A4PFc01knTsjB
         +oOv8r2KopJwuWgidw6XdRwZqm891cUfZxk1pnlW8Rvw2wBcCbBq32uPwtOuKnouCf1Y
         lYb42CbTRAEk4DW2u0MM0vbB8Ed5BTUCadJeyknc9k859ZcuJ1xsAQYNff0CvbcjpKkM
         7n0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531547; x=1798136347;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zOnUnzpsTg/sTBfJjz4AtU7vOg9gnqqJ9qJx9qMv3g=;
        b=yg6FO2sWlktZzMm4C028tUxfolDVRnIEMOYUgfyb7lzgfvHk3rJdE8eN4LETPgDgGp
         sdWuxJe45ZR6BiMY5Lra+c5NMBFwvX4QAkHOXyf72s5/7M9ZKnkX8e/BMFKsJVqa/Z2q
         EI1TklaHIeZstst/cNjcHr+84Ae1PA1lBI9uz6yL2EBGi/n6Id7mFU9J0zS8gSwNXuTk
         8IKsHwl/kDaAPOUsU0g6C5g+wdre9Jo0Im0Edda6s2aPdDcPcBZBTw1lsWBB+9knF91k
         sNDXSkXQhLDh2BLIFP3T4/dvDg7YHZb7mkPQgK7145wS2ME4iZjxEToyPs3C7F68rAfh
         ZL3g==
X-Forwarded-Encrypted: i=1; AL+hErHg4bfIxx5OCfwJvDYKoJv2HUmz3OpejdDpm5tDFv8XTgI1VgGwfqATftFRYmmXDn4fRYEdrrMwvim5k/eC1BcemQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGKwQLBbCBEo4cqyjVgNTSmyrHxLI1gNDkQ4nao8lS0NtR/jdU7
	O8MwjQiR2iIL9uU4a9vovm46U+S19xp98/OA4XYhwtMK88KODv83BQRy8VNDsmlaDas=
X-Gm-Gg: AZFdTZcdnBoPmKhbJI2HVM9+PxrvA0bLHG7Czu+8x81abPrIToywN3i9LmWdo49G8Vs
	wp/cfaU10kMPfCWFfOVf9sWqlx67Fi1zAD3B6cEVUnSVmxfzahIhsaY7wnxB7gs6w+uExH1x9QU
	dCldbNpOjeuoCYFIU+dwCBse1StZ7p31iLofmEoAMmpsI6A8GzStMuyP77zpFlsmDsRHK+vQYVh
	6vliFPtMJitgwOVuHsz/I5XDfKZ6MCn54xt1Mv2j7ZEV/TmFcySdM6R7XRRTmnzCmGh3rFB0ULT
	D8b0b9LJJKB4bf+fsjkNsX/rjx5EN6WQ9U8/7nfId7XfJHBaf1fqkwSAyTYWciBEQtNKOauSBFc
	QPJsN9xZghS80v+1g8egyXYymtSwIOlDKoXpT3s1YQMoN66KNq5IE0h/KetXd599k8KRrsDlC9P
	0aHAJLSXzm+/C02Oaw/5IvKlH2HcDovKyRtvP3gKB1z7k04kOeEHBzBOMf4yQq5mLctgX52UEV8
	ORMplnC0cecOF4j8qBjnOtqir4vzL94SWPqkRsyC2ube9Vjj3ukrBEWw9c5HW5c+wy7OstnAmcV
	RBzVfflFPXta2SfZbvxKxpO8h55WZyqKy4kACynNR9WLlCbkYylrZD39VA1i+Q9y8Q9+ZNsRYYP
	S
X-Received: by 2002:a05:600c:19c6:b0:4bd:8d60:42e7 with SMTP id 5b1f17b1804b1-4bd9e10c927mr44490875e9.10.1797531547644;
        Thu, 17 Dec 2026 10:19:07 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb84ef5ae2sm8881945f8f.34.2026.12.17.10.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:19:07 -0800 (PST)
Message-ID: <f86acd36859ffc7d5c7d1fa4464eaf8b08713986.camel@linaro.org>
Subject: Re: [PATCH v4 4/7] thermal/drivers/samsung: acpm-tmu: add
 .get_trend()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, Krzysztof Kozlowski	
 <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar	
 <alim.akhtar@samsung.com>, Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki"	 <rafael@kernel.org>, Daniel Lezcano
 <daniel.lezcano@kernel.org>, Zhang Rui	 <rui.zhang@intel.com>, Lukasz Luba
 <lukasz.luba@arm.com>, Alexey Klimov	 <alexey.klimov@linaro.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, Juan Yescas
	 <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable+noautosel@kernel.org
Date: Thu, 17 Dec 2026 18:19:46 +0000
In-Reply-To: <5cd93d0d-4d3f-4ece-be36-63a83aa4883c@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-4-46402d9fa4d8@linaro.org>
	 <5cd93d0d-4d3f-4ece-be36-63a83aa4883c@linaro.org>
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

Hi Tudor,

Thanks for the review!

On Wed, 2026-12-16 at 13:16 +0200, Tudor Ambarus wrote:
> > +    bool enabled;
>
> nit: unrelated change

Since this patch adds 'temp' and updates the comment to
"Protected by the thermal zone lock", leaving 'enabled' below it
would make it look as if it was also protected by the thermal zone
lock rather than 'sensor->lock' (which is what actually protects it,
e.g. during suspend/resume in acpm_tmu_control()). That's why I moved
it up here.

> > +    if (sensor->temp =3D=3D THERMAL_TEMP_INVALID)
> > +        return -EINVAL;
>
> nit: the THERMAL_TEMP_INVALID check can't trigger, since step_wise only
> runs after a successful .get_temp() in the same tz->lock section. Fine
> to keep as a guard.

True. I'll keep it in case another caller or ordering ever invokes
.get_trend() before a successful .get_temp().

> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

Thank you,
Andre'

