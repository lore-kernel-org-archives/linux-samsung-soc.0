Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507181;
	b=pZ7zmAUOxVgxA7znZWT+LzkIi2rz0Eof7MA8CV2RqMJCr9WJo301tPrOby9WNQNRwv/E
	 CJ1hV1Jx2a1lLyXEVsYvEc7WFTCk/FgI1RlZy9rMY8BSnWM2tcX34oc0/VR7FJLeQrtXi
	 omWsuEzvjVq33JWsBZ40HJRACn+on4B6J47uR6ru0g5n+pTyEjxYiVckCN8NkKpf93r8/
	 dG8hWUTTkVNHO2FBp8+IcwMxq7eLUAr0dgTk4d6gtv4rS/cmOGpStZCl4xR8Ntx1xQTwD
	 xzlXHMYE2pvlz4sdEjc1bQDGx/tkD857DMG/JOE4qqml2OTxQHL59VngNTgThAvkvaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=dG7P1yyIIF9M3kxE2iIECSVdMCYE/zO49b55W/CR98E=;
	b=dz3GS90Y9AdjgKWwPVb5gNrDs424f5bbIX5bLWKrVLkuOU8UfFJtJalVBU7CEeU6hY6u
	 LxgieYRHZoFukgg3aaeg5wG/xiIjzs2+ax38d2dL9o28bDgPmkiGArFrYgewWTqGRTXgX
	 0Pr7+FSSQFt/j3BJBXSPp9qj5Pk56S0qAnykSZ6lLpSKuNE5a+EwYs7XdQeP2Fdli0UA3
	 KXGQKoTDGsi7y9b8Zuu0vA1BbtMAPR3N1ohpUlvEfBUdSp3ub4zVTSW4Bm0Dot4lBhwqB
	 aWqBze4DsrQAT3REyJU7G2qUEsCQ2g8hawryB7r4kG3jDtTVqaHgt0cmv8Wv/HqgzWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=icB5v81H;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839CD606A329
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 11:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 839CD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=icB5v81H
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so462480f8f.0
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 03:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797507180; x=1798111980; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dG7P1yyIIF9M3kxE2iIECSVdMCYE/zO49b55W/CR98E=;
        b=icB5v81HHDLgXL0X+dbdfoiFk7zafyE54tKlQsL++36UvChZ9w4wNemXX54sFdKV+N
         N5ZJGU6/EDK+T4ep8OF49aILXoqIrMtAKc2ceBE0MOZzrSWm2/R+WZjY+le2yED0E1K9
         LJPLQa880peirHAze/jPOGezyGRrCPaL7XWfTasrIyWxouNsc2QmHhHFiM1IZU5ZDlm8
         1uDr0zqWXFBzpU8m+6w4neUWcuh4Oy7vatDzm3RspFDyhi3YLr7j0LaQ3Y5m3IM0B40U
         s1/D0075PeA6O0zARu1nTY+9X/Wrv/jYIeJH6L1sNp37ENoJSH0DwfD9RkLiHsYa4nwH
         D0Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507180; x=1798111980;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dG7P1yyIIF9M3kxE2iIECSVdMCYE/zO49b55W/CR98E=;
        b=X2os/ZE3z6SUT/ZjUMqCQeG3a9YqorLAF+CKKcPcvf9YQNOiCGHw+y2G1zouN9AMZR
         iLssPqd4YSAJF/2+7eJiNK30m71Aouwd2OlDXa7ghgoqqFEeLd4JQcoYsq7OONyIesB5
         2gpoYWMtiR6owuSeiXsX/H9GDzeinioyRBq0esG4IyjR4qOfAFCBmi8DY+JciJmtutNd
         4gYah5Y1kxwYPvovhe2AjO9VaPA3HB3QxLVrT70p9AKP4nThFcyT51v82joUAO6IIs42
         5QAFcidQNOPFjo5Jk9mZPEVBzeQxAgj4DRwusBbu3xT6gicJEWFzhfDTVAgDxcn+qq1H
         uCIA==
X-Forwarded-Encrypted: i=1; AL+hErGad7GV0P/zmAsXJOW5MLpESmndy/r6cqAWYettIcRk9xQ0qNds2E7+PdSJVa7ybQ6BY0IVtIqWWVRc4YV272rtIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFq18NH/Q6QiWxW0FTQfZH5+EuHAQU7SGsWgvaGsVo1UAXixtWE
	9ReoC7MRV/tcXm2UA/FT2ZaBzhxSu9OjFQUrcLNfTjsKzi6qUaflPxHNBNGgtKRGEIc=
X-Gm-Gg: AZFdTZexFlznNC1BpiiHTZDA1cbU/IPR4oaYEut2NCJ6/ZT49eHGTVTRj288oJHBojo
	OQ2ovcRP/ts5IQrDQCRA10tPoXr/4bJfcggc9RyT3hisxor4YP2pzlGfj1OzsBYBA4cmJAlQUKp
	v+A0PjmxxSzFw+ZTSivdoXog82iu8Xtka+elrak+5tC597JE0cDLxUGsfndIX45EZF3oAGvvV4S
	D//A9gmFVJPPRYkpW3p+SuEWERkPGTy7mRuIKpnkHDkntrJczme5o4meGwEc3dsV4QSGXNxvBcI
	IQtDTPrfnoZEfZSltsING27uT8EuDc/kmE8eOvQlxCyKa73jGBM8rntopLNju9aenAK/nyr37Pn
	tUmxxxgqna/gyNSjKm/bMWMSsGkW7OBmWV+SDaHtzrR6z40ozP2jG8SFlEuUxaQaYYHKG++yyTE
	HNX9/NKhbywCsnT1TuU/C4PgctTQT+oE89kSfH3h1wjD2wYKAUIrHqelGxSJtQK+gFcwBxxCxQr
	q0NAEkY1gid0sWJQk3zDXwQTTOjOBVqOTeNnmWzQw14MWL9fRaYqvS3Yym7txB3HdxsD31juq1v
	RXxegtAZExzt7vJ90U0V7lYecC4g0if0kZbP+FDn9B/rWDn9Zj9Dy5mF+bF8uY+ezJVNbd/BY0x
	yIA==
X-Received: by 2002:adf:e197:0:b0:4e9:c425:3c9f with SMTP id ffacd0b85a97d-4ec20baf48cmr2722186f8f.57.1797507178866;
        Thu, 17 Dec 2026 03:32:58 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm13389489f8f.4.2026.12.17.03.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:32:58 -0800 (PST)
Message-ID: <d977902083e66f2c33960e7ae6f8b7f7767c7992.camel@linaro.org>
Subject: Re: [PATCH 02/11] dt-bindings: iio: adc: add samsung,s2mpg10-meter
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Conor Dooley <conor@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, David
 Lechner <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?=
 <nuno.sa@analog.com>, Andy Shevchenko	 <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Peter Griffin	 <peter.griffin@linaro.org>, Tudor
 Ambarus <tudor.ambarus@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Vincent
 Guittot <vincent.guittot@linaro.org>
Date: Thu, 17 Dec 2026 11:33:37 +0000
In-Reply-To: <20261215-bring-brisket-683fb5f88e6b@spud>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
	 <20261215-s2mpg1x-odpm-v1-2-4e28d6b77caf@linaro.org>
	 <20261215-bring-brisket-683fb5f88e6b@spud>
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

Hi Conor,

Thanks for your review.

On Tue, 2026-12-15 at 19:11 +0000, Conor Dooley wrote:
> On Tue, Dec 15, 2026 at 03:44:12PM +0000, Andr=C3=A9 Draszik wrote:
> > The Samsung S2MPG10 and S2MPG11 PMICs contain a power meter that
> > measures current and power using a multiplexed 12-bit ADC. Its inputs
> > are the outputs of the PMIC's buck converters and LDOs, and three
> > external rails per PMIC, each sensed across a shunt resistor. The power
> > meter also measures the voltage on the VSEN_P pin of each external rail
> > and the battery voltage. Up to eight inputs can be measured at a time.
> >=20
> > Add a binding and specifier header for the power meter covering optiona=
l
> > channel labels, shunt resistors on external sense inputs, and consumer
> > references. All outputs of the PMIC's regulators can be measured
> > without further description. A channel node gives an internal rail a
> > label, or describes an external rail's label and the value of its
> > shunt resistor. Consumers refer to a measurement of an input using two
> > cells.
> >=20
>=20
> Please note in your commit message why a fallback compatible is not
> suitable, or use one.

Done in v2:

    samsung,s2mpg11-meter does not use samsung,s2mpg10-meter as a fallback
    compatible because S2MPG11 has a shifted meter register map (an extra
    control register shifts BUCKEN, MUXSEL and LPF registers, and moves
    LPF_MODE from CTRL4 to CTRL5), a different set of internal regulators
    with different current and power scales, and lacks S2MPG10's DSM offset
    trim registers.

Cheers,
A.

> > diff --git a/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-=
meter.yaml
> > b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml
> > new file mode 100644
> > index 000000000000..9533915acd57
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.y=
aml
> > [...]
> > +=C2=A0=C2=A0=C2=A0 properties:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 reg:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 description: |
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 The regulator m=
eter input (S2MPG10_METER_BUCK* / S2MPG10_METER_LDO*):
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 4 .=
. 13=C2=A0 - buck1m .. buck10m (S2MPG10), buck1s .. buck10s (S2MPG11)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 14 =
.. 16 - buckd, bucka, buckboost (S2MPG11 only)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 17 =
.. 31 - ldo1m .. ldo15m (S2MPG10), ldo1s .. ldo15s (S2MPG11)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 32 =
.. 47 - ldo16m .. ldo31m (S2MPG10 only)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 minimum: 4
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 maximum: 47
>=20
> I think this should be presented in hex, to match the node address.
> Otherwise this is going to be a massive source of confusion I think.

Makes sense. I've changed this as well as the defines to hex for v2

Cheers,
Andre
