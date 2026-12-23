Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017076;
	b=qHVEDFDqUJlSTk8CWc8dKzJX7vb8JC9F1+Sp0ezsrduIYG1YNzONEGXpxvWL/LWo+9E9
	 2Ix1DeJgpgFDldBDtsiD2qws13d80V/mEb0P0t5s5n9PNF0oFj0KlxSo28r71QrsaNJRH
	 N772Y3BsZCxfcTHIrUCXDRZA6bxloh/7tJ+QQGd2DxiIWAjG/uxgnq0hnGgGyhcduiAwT
	 LCy+ymyCwz1cWS3cqwMemEMMK5Kar3/7Xxc8rswm53BjgaHC+TxGD1bt9SgZlkxiq0vrM
	 KKBFqyKyDaay96Ev/dKerf5MiN8/VcInXgMTxCzmNbRtMPBJpjBX0OninHy7l5VmTtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=YV1wy0vLBbx+aHkiOb9nkaz3kRRXl/jt1peWTUAK1Os=;
	b=pbzbDEVCHKvUR/D9HCfr+3KSmClfrasQQp8uwEEYubhcoEEiYNr5IZyuHyNWUhEQ08au
	 fQ0gbvACfjZh6152g4n+3CnvFtRfwzxSWONRQHc++4GLtVaOETOxAZyGoPCltuk2B4QAc
	 LhkPuAe9BPYCRD3fzYUH83/7hmJBF7vkJKA0FisqLod5XdjKgRXU390bK+v/xNYeHhguJ
	 WUIUQ/WxZKOw0rdWhuNU1iOR9tXHRvNs24qj65gFSXB7LhcjAD4nD2/MZ+ctAqfYxTU6N
	 I3MJ1JKVzrFENSfKIXQJQ0YK858YGuj1PpFzsLTxNESyOnUMytA39Qob7d5PsAqBLyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="Ywopja/4";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B812606A31A
	for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 09:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B812606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ywopja/4
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-49d05d51553so11845575e9.2
        for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 01:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798017074; x=1798621874; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=YV1wy0vLBbx+aHkiOb9nkaz3kRRXl/jt1peWTUAK1Os=;
        b=Ywopja/4DNnEpEu7OjPeHKk7A3/H//Nr+Ws3Sx+3doq40cP+sfa5HznxmMLwMr6+Ia
         GbwZHWYhIVdOzV/NVANmp3Qca1qEX/a8A7q0YxvfI88LeP+mNWTkufcvF/kB2o5MLSG9
         omJnul9r8i9KRiav7ntP0IiC8rYC8RmT66p6aPK6jpA3p95k3n+DaMX9/Jef5K7qarGJ
         pJTrtWrSs/3/znDmaakjWYB9brBmch+NdzMrh0XcWatWJmntJzVfdp3v/Cqyolwj+He0
         v+OvH8zWCodI9C3Mlwyt9Kr8zBR/EpdikBVevTXlTva6hHPW3qYkRuip/duyPIe3Z3A7
         8t1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798017074; x=1798621874;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YV1wy0vLBbx+aHkiOb9nkaz3kRRXl/jt1peWTUAK1Os=;
        b=THlxmSuvSMliBOSb3eWWDndbQYqGdPVoiX2I5JVMAjttbEChExdOzfLIp/D4PesL6M
         +WsSnYTXuJnqqzDNXEbNjhDsCFfQ5iIjDbIHK+jc5q8uG0z1v69hSTY4oIXGNiCLuVOd
         9VrDM/FPER9vO4dnXNds8MJgDNJeVdpa1Rfp1NsXgXR3Wk0k5ZTIXTeLr1bLa9u1nl9+
         FQ/Kxe98mySYuaWxDJCYCwGAOj8SyweQ5wQIYm3TMS30z8bCDkPFMxFTfPpfanMam6f3
         bACpcE4Q4hlg5gDM4rUQMZXvKNJlm+aE7jzq9jts5c/gpSHr0cGDHdBzbRFuR+9ve0BN
         3vlw==
X-Forwarded-Encrypted: i=1; AL+hErHUVlsacJpe+iZTw9pOtketgn4Ati6Xio7ZdbMTnZujnBYA7SDKgPqX6lKofloq0FO55qWhKkocYGHLpO0Sd9hBtw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFnlzt0It8duhtdLQaFkXfYPAk1YGFQAN0jV0Mj2/G1dlX+lvFH
	Ss4q/NTHqEr5jAQlb1P6bs83/wPQQPJpNrsk4BlXmtckogqvXLfQRzjJIdeyeVQeMKM=
X-Gm-Gg: AZFdTZen+hhOSbY3AzF/86HsnnmielAFvwwoZ2qhmSvmjmHnbNOuItMAp3jK2nqxT7O
	AdxTl/JVmlpBDH1Ud1uZfmBrgRJRd4XcGc2hng0d2fbVpOrkMQAbzFBIQ8NAEpWyMAIg2YQZclf
	Eqe/KK2dCllRwU+x5AIqa00sREMumilVkAeGlLmZHC0/m3VP6px7JyVZiZT5NjHUQDW9hxSc69J
	/qftnGFuWMYpEd4sQJp6VPkN3pS3ABmTEicYtNYkMWm9bnf45brSnnnbn0OFaAxHTI3E7naCzF+
	TA63wDtkDOHUVE4KnprA368dmc+3MigNWmeuXCv/2vo/ibTBI/CgqBWOBq825oHp656Q8Ddzuna
	UxT+d1ze/CpGc6ywYHRcXy99KmN99eEvSaWBF07jOwiJg8NcVzQajIHAzIiMZj08vzzERrHaBZS
	JdxeFQMh1l1CCsndp6gmTohMO/oYdDiO990vUsevQZE5ZpqBDU6mbQs367bDR4+PHYyjXLl1NG2
	PHgAkPBWmZnlHwpzF78LGjeR3FR68bJ/5VWprTRh3nPpio1vL0XOg4868JGPSfXTiZNI2FGtN/4
	vk4FjPnNxwmtDeCSOv2A4w3i2MThLRKuKrm96QzXaRDmsbPwjzSWhXE=
X-Received: by 2002:a05:600c:46d0:b0:4bd:ceba:e606 with SMTP id 5b1f17b1804b1-4bdcf8d0975mr93901035e9.23.1798017074041;
        Wed, 23 Dec 2026 01:11:14 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm116187585e9.3.2026.12.23.01.11.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:11:12 -0800 (PST)
Message-ID: <97fdf54576e6a422e89432801766d0d763256fee.camel@linaro.org>
Subject: Re: [PATCH v2 00/18] iio: adc: add Samsung S2MPG10/S2MPG11 power
 meter
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Jonathan Cameron <jic23@kernel.org>, Andy Shevchenko <andy@kernel.org>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, 	mfd@lists.linux.dev,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Conor
 Dooley	 <conor.dooley@microchip.com>, Lee Jones <lee@kernel.org>, David
 Lechner	 <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?=
 <nuno.sa@analog.com>,  Rob Herring <robh@kernel.org>, Krzysztof Kozlowski
 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,  Peter Griffin
 <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, Alim
 Akhtar	 <alim.akhtar@samsung.com>
Date: Wed, 23 Dec 2026 09:11:59 +0000
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-17 at 22:34 +0000, Andr=C3=A9 Draszik wrote:
> The Samsung S2MPG10 and S2MPG11 PMICs, used on Google Pixel 6 (oriole)
> and Pixel 6 Pro (raven), contain an on-chip power meter. Each PMIC
> measures the power or current of up to eight of its buck converter and
> LDO outputs, and of three external rails sensed across shunt resistors,
> using a multiplexed 12-bit ADC, and accumulates the power samples.

Andy, Jonathan, thanks for taking the time to review this series and
valuable feedback.

I plan on going through your comments in the new year.

Thanks,
Andre'
