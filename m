Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466795;
	b=zW9a2IMSG4Z3vTGWHeN7YeAGeX0kfX4ezTsClOMnP7xmqEnlq0ZLJqY2H5CYjY+40cSX
	 7Mj6pJQJuXI9W79HwNltKMuSgc/zW37nwYgm2VoZifN1eoZFtaE2a1Np2s9UsiVOTdLBn
	 +xXzYtYkmEEldmr2COgDoyBCHYK+vC8ihfKb2OelNmNSHK5rht+NjrQOxzIFYmrlEkC1F
	 CeaJKbXkGriHxAMGWUeGPTpm55ip/c448YtnUbue1qkIyEDHl8s2Qq9vVaEkt6oj2M9LM
	 xwEqm0DnTFJNLMMDc17s74UqK+vj1jtohiJYc5nlP8ujsN9HcdDYajVj5j3hpnHh7Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Vg9FnoFw0cztYaI8+xwoxWAsyGrR73hDMz9ayzF8w9k=;
	b=R+sgYCZYV+xz31c7Z62IMAttrJMFz3PkBrHyFwpF40uCpuDz/5EfJmqDPd2v9y98k2xy
	 yLzvC6EeE0WNLxNDPcVeBFUChe5YsS6hIIvfrKEQjH1LQjJJwJJhprC3wKQsHH0hoiv7c
	 WmG2CF4BJfzrzO2dXFz2jUKvRMC/06wvWw2FShci0hFUircBA+XY54XBKg4QoDRhYmB1s
	 W5AzC4k4pz0R4Ksl9WQ0h7opR40t9dz/vD/fnzxop8viufHJKyYxAPOLNfT5S3jFbvBfE
	 +r/MTIZ0K2zqCPZvoP3FyLKC6ohpZy9/bTy9hk7zWJJLYMB89Ci4GfJzpeN7Pzl87Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5w1mabA;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD503606A322
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 00:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD503606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5w1mabA
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4aa5833c263so86587f8f.2
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 16:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466793; x=1798071593; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Vg9FnoFw0cztYaI8+xwoxWAsyGrR73hDMz9ayzF8w9k=;
        b=F5w1mabAzd2rFcBMHwDCvsTqIOZKgtip6hqqh3njmFrhluDShk9IydcoOgtmLBsfzp
         dIUilpbqC0f3EMuWy2WPu0mdo1VKQ46vliPZyenFrGov1dfGqTGAjCP4ic1bB8dHP7yV
         UV5+MEMvbwDxrezNoI3V+4njFCiIrKmtFDNOUrft1kSwUiP6liPtdDYcULScrAd4MhGC
         ithYMMxUBR0r/NuI9lXCZ45eSolxnt0MCAVxoz6nYC2K1MrMrFxdr/KzVrP6KQGk+jJ1
         7GWIosvMx8dKbQJHdoQJkVAIa2LiJYsS73TnO/eL9MKGfzqOFxq5dPpefET0HLFAespg
         O0IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466793; x=1798071593;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vg9FnoFw0cztYaI8+xwoxWAsyGrR73hDMz9ayzF8w9k=;
        b=EaDcLMKVB11f0QwoBibt1wW5C7+m43nh3SazUzjPuVtKsHXz52l5UI/BbrXjuEdhIr
         QA8pLp/Zmtv3fstDG3wQYlm4eGkDyKoExApe5ecdkSLDPeIFNzGFHO9bV/8AayvtsKRL
         dQKdD9zHOCzO2hau4w52KWzSKExoUW6Y1BeblAwckVRIv+E1VRKXN71eeFQiaXKnJ+X8
         JjpVt8Cj26gtYbegSK0Jm9gwdMc2eC9J2IZVRDIvGdvVYNDKLT3BNCqk7xjBWoCRs4xL
         RT1u1VHInyXE4PXq2cSjrECvPeQYvLnbB8g8BJyaW2+SlTqqlYYXVdSAaZ4gQAAu18tP
         QQdA==
X-Forwarded-Encrypted: i=1; AL+hErF0f/7xD1HAVenwPkdLY9d7J+e24r05os6oqIo66D3L69pJzQmr5CAc7LxiXatb4gSD/Pa+mqnX0i6JRHsYr1ZETQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH9P5ckUkTfsFFc4aRzKpuhIFTV7WR6tPMomrGx1XGiKihSMYXH
	/b5jTVXre6Ru0Wx4WaOgiPxpWIdiLA8uvPUuSciDfRNxAaLHklUDZyLp
X-Gm-Gg: AZFdTZeV6E9y4/wtuc14YdXqbcYwye2fOne6aWVHMYvl8KHAoex1WEx4N5EvNbUB1hJ
	ncmGsSFGR07fspUE8JT9uiELsashfqdNC/xnn/U9/sEYGfoima6Dw+yq0ZEjmS3BJojgsKBDN4T
	aH745//ybL4MYAo/CNj1de+CgIFFeh7jHhUAeqjHE6aMK9pnVycQH7PrudM1K8PYx9zX8mCxB7s
	TFK0pJySMj9HrCUYXtXueIlef8j0U8tw5YreI/WvBCppptScM5pHcDfgRpNMpd16xinjzA2vpX8
	n9km0WTQOOjKUYAOHXcVT9cruQg1LRrNJBXUeppxNDcjcWTXVviofdHuGeyZ+s6/5MLH7iJrPh1
	TIXWZyDZqVNMu+VM9YJtSP8H+zLAtwElcWsVpYhoKqfZdq3Aalug0PRaSHuKalPAxH02UEmjUp7
	0VVWIyyzSKscp/sUnGOXDukh7+eclO2kh3TpzEvdmy9pQkNGdFIhTrmHV3K0IQlYlcFxUbIS7hN
	0tBYt5oSk14IjpoDSv/X6C2mzs6FRfTZXULtFkAinCEMwCVOqGnJUjI9vSTaGKxB/WUk17/71pA
	HpIsk+z/YUUd/Wj1p5Ytlm1PijXbq+bcWKF0kLjl+iF5OGTzDn/0ZBisi9Igyc5DrEs/L8fLUBO
	3W1QWQUpia1DwTq57aOZdisf34sZjwSfllgrxePE2IXSV6sfdSw==
X-Received: by 2002:a05:6000:22ca:b0:4d7:a608:379e with SMTP id ffacd0b85a97d-4ec1ebe0914mr191359f8f.25.1797466793042;
        Wed, 16 Dec 2026 16:19:53 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm10116178f8f.14.2026.12.16.16.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:19:52 -0800 (PST)
Message-ID: <0dd77aad62380f13239d4fd8b0b09d0d588c2187.camel@gmail.com>
Subject: Re: [PATCH v4] dt-bindings: usb: samsung,exynos-dwc3: Add
 Exynos7885 support
From: David Virag <virag.david003@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring	
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley	
 <conor+dt@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim
 Akhtar	 <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Umer Uddin
	 <umer.uddin@mentallysanemainliners.org>, linux-usb@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	phone-devel@vger.kernel.org
Date: Thu, 17 Dec 2026 01:19:51 +0100
In-Reply-To: <20261217000926.2255516-1-virag.david003@gmail.com>
References: <20261217000926.2255516-1-virag.david003@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-17 at 01:09 +0100, David Virag wrote:
> Exynos7885 SoC has a DWC3 compatible USB controller, so it can reuse
> the
> existing Exynos glue layer. It is also compatible with the Exynos850
> variant. Document Exynos7885 compatible.
>=20
> Signed-off-by: David Virag <virag.david003@gmail.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> ---
> This patch is split from a set consisting of DWC3, PHY, and DT
> patches
> to support USB on the Exynos7885 SoC [1].
>=20
> [1]
> https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.=
david003@gmail.com/T/
>=20
> Changes in v2:
> =C2=A0- Use samsung,exynos850-dwusb3 fallback compatible
>=20
> Changes in v3:
> =C2=A0- Use an enum with the exynos990 entry to keep the exynos850-
> compatible
> =C2=A0=C2=A0 entries together and keep code clean.
>=20
> Changes in v4:
> =C2=A0- Split DWC3 patch out of the set
> =C2=A0- Add Reviewed-by tag
>=20
> =C2=A0Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml | 3
> +++
> =C2=A01 file changed, 3 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/usb/samsung,exynos-
> dwc3.yaml b/Documentation/devicetree/bindings/usb/samsung,exynos-
> dwc3.yaml
> index 8af0143c3e47..f62e3ed82257 100644
> --- a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
> +++ b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
> @@ -24,6 +24,9 @@ properties:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - items:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos8890-dwusb3
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos7-dwusb3
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - items:
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: samsung,=
exynos7885-dwusb3
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: samsung,=
exynos850-dwusb3
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - items:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos990-dwusb3
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos850-dwusb3

I seem to have accidentally sent an older version of the patch with the
new commit message/changelog. Apologies for the noise, I am sending v5
to fix it!
