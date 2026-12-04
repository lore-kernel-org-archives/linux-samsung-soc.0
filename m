Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406837;
	b=Q4edELP8x3LkDPW6VIAPzgADM+aNzcS77STuX88k7D2C+jckI+hNyAlFlga085iDWGt0
	 rEcjh8Ad6RYUXBpwmyZ4+rBHosO8wz9AHuQTz1UGK9leMmWorAcrYQWaGTTQ/9B5xakzh
	 HywcPvhwl0FlfxbwMTeOxpIifSxrk/pRyNc0Jwf5IqFp1ru6Dagd2DpIDTr7posGpAw9Z
	 feDfcR1RHdmmydiXPB1dGBiTCRkh7D3Brl9/Rm8UA/4DR+tjcWJsB6ZJKgvPLgTEMonFk
	 IrP5iDAZvIj+QPNYA2fKqzC3BcYPo0wd9YF0UIxZWje7tmrVts45OFLJDXh3b3WTgtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=aG1bBH+QKp6Yft9pvHtYgfX1/6XieMn5mXbEzio0Jk0=;
	b=BsniZasmyAo1UpTAvCWrg1jkM+KdDBhxLC/j6zwDj4L1UEcOD1Z6u24BnabFJSe3pfZq
	 DQCVQh76fiThHImzx3rAZD9Q4UcpR3+Uhin89v+a2R5wTTdau7vBPFL6Ht9VAzp+XCsTt
	 VLbBXKNQU5UUJCjexYTanYPGVpf38z9DKj+HpuWzKSQXgiYjZPkAyjPZF+JhVc9rXDDWY
	 ZjfBBvqqt8O21ojPKWayBsmtpYdxTP1BxL6ehBoSf6m7VGPd48cjoLPuLFmAPLCucMZFY
	 V2pUrNWT7ejeNXEjaQOE/I6NhEJeaxbQnxAPMECcrBDqaOVsJK26GSy3T1zRSV740rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKew5o1c;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A91A606A32D
	for <linux-samsung-soc@vger.kernel.org>; Fri,  4 Dec 2026 17:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A91A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EKew5o1c
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso8486055e9.2
        for <linux-samsung-soc@vger.kernel.org>; Fri, 04 Dec 2026 09:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796406836; x=1797011636; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aG1bBH+QKp6Yft9pvHtYgfX1/6XieMn5mXbEzio0Jk0=;
        b=EKew5o1c4ycVs6uvbN68d9XVJzqXDecwGKMHSQqMsKTQJwshy7Npvwpc/BxlfXZnNT
         DwFIAvv0iRsN0LUa9iFdLM6XPsa5lMqfuBhBnXAOTAjpgJNboUugwNUBbf40H3le6zxh
         aW3EoBkx1UNEzSccISB/O7RFUEffOjeIG0qzAMvsQkOPjVHJj52MQPqCijLz0WKVi/FH
         qW7MZFNHzBGo6r7GeqhUg/DzUMDrYV5hGGbtkAMNv4lyv6bA2n+iEn5HTsXcmcsoltXt
         Qm92zREM6qwpzmkcmW0tPLX6E84+n0FmX1cWaYZSnJEBBup5gWFW2SXcz388TPbh72vI
         UvAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406836; x=1797011636;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aG1bBH+QKp6Yft9pvHtYgfX1/6XieMn5mXbEzio0Jk0=;
        b=lTL+E1Mh/fiSVvo7zdPa2J8tMlor2wFSm7fQxGqv6obcAjE5rtm4ZODyj8Wx+dT67d
         8sbOoh4RsPrP0nVHEbWGlLk574VPxxUOwjNdw7fg1Rj8rqtO5KCIbJxvRn0u6IR4MRTL
         ubF5u2o0h/DKMygJBGi2Q6ZhTi9eRVY/XfzKEThQSik1H9j4ZhbkU/pS4xlaWDB1Qye2
         xIiHSijI8JzCSIPXXUS+4taWtTU4iDTXbTSkd3+sFEPOcyk3iIVEl+4zl2KdicfAe0U2
         xl0cyM4Te3g0H3AZAMqPeJjgyE0dx/fVr2Zsz1FcYrZfTIga19ZYHx4ErxXDkloSa7Cg
         fpBw==
X-Forwarded-Encrypted: i=1; AL+hErF8ErQXvgvNrlfrZ1mOQUTroC3fkQJPmR6Z6utOHdgsvWY3DW6AGN0zaxELC8H4MQh/p30KCXwysUMK0snocDBjqQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Hosxcd3NMXHdjoKxm3mRcOiUEIqGo+QjEcV0FcwnxZnMci9U0
	3JHw5zjubIE6LIhgXz7GWa20MXFTgyaECqgJBGE0ctznprGfKsMmAyQq
X-Gm-Gg: AZFdTZcPbiQQaT13DPTZN8NOn6ALsB/dxEXqf6w1UcVOtTOER3oEXD4qBtq21Eb/hT8
	JF4vPyPniye79ZhU0+NjRQo29VPRIi+fqOsvDGrhfcyjXdDNTa9BXCm8NtT3MAT6rTPecnxFYmb
	5Y7Y4c0hb3lY2zv5YOJj1y14AWw/jXwRgEaEcZFEAewWFWegQchgzFLwWp6AXDGkoTOCXVLGirG
	F0Y7q9RdTpkBYQZUk5TNgII8FkSvAtK98T5a96oRriiB5/coyvlY31Z4NTrIi2gMqVqegHZAfVV
	lYCBKvLtQuylKj+KYefXlXUwJ62qS/K4y8UmdB/CYGaJ1MI70CMnOIdufKKn9Zh5ZwXTByVftFy
	rpT05bZ0qX9RNCPAqsjy5grrIQQnXpnTMgFnMTJZJHkNQBA6d1llvpkdeg2p9+pgH4+Ui1W2D/N
	rOxISrfnP8rwUicXhCkejh+GnATl4jtmRPPF8vDSHrzDwVGM0sJpxhvb+NzOtAdo/ojuTlm9EO1
	qi3MMndGOi2xRq3Kp5AQ48IpsHDFULRyacKPKSk148obrJnQAZ3AsUnoszY57qmXaxE5Fpj5sDa
	/axSxlRe7IKBYy5Cvq+sDznuFPWgleaRxqGwgVppQz9FclGrkVxnB154garuF6vdXbSk+isTIDa
	UOjaObfkWdvXpxIRnVJbdOrJTifDu
X-Received: by 2002:a05:600c:8b5c:b0:4bb:e306:b046 with SMTP id 5b1f17b1804b1-4bbeb8eb2abmr52877375e9.27.1796406835797;
        Fri, 04 Dec 2026 09:53:55 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a2f98sm183643395e9.9.2026.12.04.09.53.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:53:55 -0800 (PST)
Message-ID: <0543ee97f468f9f427b77cd33cddfbf7a9425fdc.camel@gmail.com>
Subject: Re: [PATCH v3 3/5] phy: exynos5-usbdrd: support Exynos7885 USB PHY
From: David Virag <virag.david003@gmail.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>, Vinod Koul <vkoul@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	 <alim.akhtar@samsung.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org, Umer
 Uddin	 <umer.uddin@mentallysanemainliners.org>, Krzysztof Kozlowski	
 <krzysztof.kozlowski@oss.qualcomm.com>, Neil Armstrong	
 <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Date: Fri, 04 Dec 2026 18:53:54 +0100
In-Reply-To: <16634e7d-3bf0-41de-b16e-dea539803a3d@molgen.mpg.de>
References: <20261125145458.2594179-1-virag.david003@gmail.com>
	 <20261125145458.2594179-4-virag.david003@gmail.com>
	 <16634e7d-3bf0-41de-b16e-dea539803a3d@molgen.mpg.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Dear Paul,

On Thu, 2026-12-03 at 12:58 +0100, Paul Menzel wrote:
> Dear David,
>=20
>=20
> Thank you for your patch.
>=20
> Am 25.11.26 um 15:54 schrieb David Virag:
> > The Exynos7885 SoC has an Exynos USB PHY that theoretically
> > supports
> > USB3 SuperSpeed, but all known devices using it only have USB2 and
> > the
> > vendor driver has USB3 function stubbed out, so we'll only support
> > USB2.
> >=20
> > Apart from this mysterius USB3 capability, it's the closest to
> > Exynos850
>=20
> mysteri*o*us

Woops, will fix.

> [...]
> > +static const struct exynos5_usbdrd_phy_drvdata
> > exynos7885_usbdrd_phy =3D {
> > +=09.phy_cfg=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =3D phy_cfg_exynos850,
> > +=09.phy_ops=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =3D &exynos850_usbdrd_phy_ops,
>=20
> `.n_phy_cfg` is missing. Since commit ba6618a1e7c0 ("phy:=20
> exynos5-usbdrd: Use dynamic phy_cfg size to prevent OOB access"), in=20
> Linus=E2=80=99 tree since v7.4-rc5, the driver creates `n_phy_cfg` PHYs, =
so
> with=20
> this entry it creates none, and `exynos5_usbdrd_phy_xlate()` warns
> and=20
> returns -ENODEV for index 0. The series applies to such a tree
> without a=20
> conflict, so the base used for the Tested-by probably predates that
> commit.
>=20
> On a Samsung Galaxy Tab A 10.1 (2019, Wi-Fi) (SM-T510, Exynos 7904),=20
> next-20261202 with this series and USB enabled like on gta3xllte,
> dwc3=20
> probes without a PHY (trace below). Adding
>=20
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 .n_phy_cfg=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =3D ARRA=
Y_SIZE(phy_cfg_exynos850),
>=20
> fixes it: the WARN is gone, and a configfs ACM gadget enumerates on
> the=20
> host at high speed (an interactive shell over ttyACM0 works).
>=20

Ah, right, that goes through the linux-phy tree (vkoul), and the usb
part goes through linux-usb (gregkh) if I understand correctly (and dts
through Krzysztof's tree).
Oh well, I'll have to figure this out. Maybe I'll have to split this
into 3 patchsets, one for the DWC3 binding, one for the PHY stuff, one
for the dts (which might have to wait a cycle).

Maintainers: Please let me know if this is the approach I should take
or something else.

Thanks for pointing this out!

>=20
> [...]
> With the change above feel free to add:
>=20
> =C2=A0=C2=A0=C2=A0=C2=A0 Tested-by: Paul Menzel <pmenzel@molgen.mpg.de>
>=20
>=20
> Kind regards,
>=20
> Paul
>=20
Thanks

Best regards,
David
