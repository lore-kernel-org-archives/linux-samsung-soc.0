Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364438;
	b=MWfHNhkJJv6zX3LRJw88rvr+/9Wuc5DEp0voAVV5fjZVdhGJsJpYNzMW0sur+VivOHeF
	 8ZNDZ2358gi/PmybTZ/nfKaAQdAW+1mUj9o/xCcva4FtIQe4ptCMjbCkrxOlwi8dR2faL
	 uu9SVKcYHWhG0m9IoS95cJCAPAvHkSZqrECHAYDlKqavhFnJTf2p9P4xgtJXB3CJvvPXv
	 fz42p2pXfeUGG5E0YX+QlVh1r0LnbpVTIvU9Va7K1EGIOA6weJ+UMBX/VDTat7Rx4CbaL
	 f4BT+6ddmUl7yERYiGUO0uxtvXQ08qM0vnJtVtXFsg1L9IorqAgwpEh/iBieZnyoaJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=MbIpHNXVsxGC7kHxPTdHtR43TyOGTG0iKvUbg0Io674=;
	b=Mxc707NYlZZLOrVYRxtTOs0HEb+TgZtIuwhy9C0B6bF0870bH2p11QspnRjhyX10aaNY
	 WpEOUjzN1Hv8xzX8+4foJqRQkmQqFKMmmbh9czz85ZGVuFOXc5aLjKuglpvN0/X2pjuO3
	 ACfC4TI961gw97mbUzWeVc9axRr6+T4EX2DLZmOUAdBprOn+ekJduSdcfPR3UH9mnHzZx
	 5UuNSApcqM5lIj5O2dzrhi9J9J2lgQgJeStzyJH/p5yEqucrICcE1BJyu7GrQvTRq4jH4
	 GMvHSWDrgT3u6coYxsnm5f9E/3pf59ljSNc5t4LLCLMFvYysdVj+VFhBY3vDWLevnMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dn8ZTCNp;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ADCD606A31F
	for <linux-samsung-soc@vger.kernel.org>; Sun, 27 Dec 2026 09:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ADCD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dn8ZTCNp
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so30553835e9.3
        for <linux-samsung-soc@vger.kernel.org>; Sun, 27 Dec 2026 01:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798364436; x=1798969236; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MbIpHNXVsxGC7kHxPTdHtR43TyOGTG0iKvUbg0Io674=;
        b=dn8ZTCNpWNvZzIJ4Z/7TJbzdLKahx+lPlssrlakSMVru7GI5nf+Ms5wCSfsgF9lR6A
         VOMy4BENbxuS6eKmPvI2VxiKs8i1WbkZOixgw/ty9WH+dDKn6EN4WukEDsvvGy9Lf3Lu
         M9HUQE6/6f8qRYhYKmyhtQwm3ogTdmFkUmvFMr03bFYWN0hE507d6tDFURVC7rwzHjsd
         w9sNMot+qP6u6LjEwd/0K1Wp2pxwNJ6Sd1012WToaRWJJt+RytwKytkaPCvTt0iRvKCZ
         afHMjm18fjEKXs20QgFiOqFMM9pT3287Ts4Y1cGXHDuWVdO6Y606UdE7c0kdSJs7q30+
         vLkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364436; x=1798969236;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MbIpHNXVsxGC7kHxPTdHtR43TyOGTG0iKvUbg0Io674=;
        b=ocp/lnzLkuNcizk/+QIAzlSA2wx6YJ7v1c3sjBwGBkqoq4kpScdyfHv8iRhiKHJb1u
         8Mf1QEnZO/zOjJ5iRmG9ARxQLTtc+PX4ElWWYOOqtBa5Tb35b1FE/jr2NeyGAU2Hknob
         Gf9oOzYpfEO9flMfTCCZLPhqFXgJn7mGxg+BUyv/a2AUCZePwrNqctJZFrTS0U/oBe9E
         tlV4+5OYGjihYr0qaXHPOfIUXUH7GImqRC/dVkCHvIMPQPzBN7zYEVZMu/Y91/DGEioj
         iSPTS/8v2U1PpzaKAvhy6PjnsnL5Hu3JI5Cpn+eWai/MLNRCQiYofoGcnlZxh7L/z62k
         4CzQ==
X-Forwarded-Encrypted: i=1; AL+hErFF9zcEk9zPMfMDAmqadFSqqyvR9pfzqZFbu5USpHOXiApogblk3BUsgMG9w1xBMTU4kDzQUe7oDBo8pEjpnOl+Vw==@vger.kernel.org
X-Gm-Message-State: AB4q+uERDp5TOPgamSsm1l6OOzKLUq9PIIf9E1NYMbGRAltXPr5DOpYH
	VcsYj0xQLFbDG4ReBe2I2wlL6dzYkPvVNLBfebi94cZw4rhHcDwUbqIy9AtGNd9TP6I=
X-Gm-Gg: AZFdTZeNzM6xKkJ9UqwMbvZsGrfzn3TvYrQt9H8sOZbkgpWxwG5sbsGdnhP+V4u9aZ7
	h56G9C7oBQsr7QE/gGGRy0XlyLgyvstP1XJdQ7Pt0W7drIKKihr5py6ra9bJDCa9e7kAkP59R0j
	FFNGg6rdHkMG0AjGv1AOJcPrLOU21djKZqVIrMVOTRYZqsbBMIwNDRbAe4lcb3ZxKkMMclIU3ii
	BN+/yXDdLIvCDpvkLeKJ/JiL22GO12025UhP6rZzg58xh9UrN5NUBS28V10AF7yU28x8kIppUjv
	XGmYbfM4kuKapo3YoCTU7rEAGofvY3Ce9wGrJIkPfdaw4JjycRcniLIKuwYblit2VhMuOWP2lIs
	hrnfWjJ0aKdX7mE+XYv46UbNtsrwso2ax88XWMjyBvs/TmuhL4sox1pWcQWNIL0CtnVgH/n7pZ1
	XuOJd8+TgcdCUqaHy9L59XmcnMHwkIpKPXDHX1v/blhC8PFACHUE3ZUt8EDbme9J8iFYQXoQL18
	/vsNhyi0+OH4i6J+f17MSQHfq0AzDVJ6akN7/740ZtXbe8PqwEQMwYWx82cdS7h5PRnm9NHolX7
	rY5OGSEFnynjSAW+yu1JRbu58F5+1vpR7aWlbK3Lu4ZDXUaOMI3+WGw=
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr277221495e9.24.1798364436369;
        Sun, 27 Dec 2026 01:40:36 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm555321235e9.1.2026.12.27.01.40.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:40:35 -0800 (PST)
Message-ID: <24cc18722111c87bc7d96026d2992b2ddec23414.camel@linaro.org>
Subject: Re: [PATCH v5 4/4] regulator: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: jiangtianyou189@gmail.com, broonie@kernel.org, krzk+dt@kernel.org, 
	lgirdwood@gmail.com, conor+dt@kernel.org, robh@kernel.org, lee@kernel.org
Cc: dsankouski@gmail.com, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
Date: Sun, 27 Dec 2026 09:41:24 +0000
In-Reply-To: <20261226-regulator-s2mpb02-v5-4-85b0775f4213@gmail.com>
References: <20261226-regulator-s2mpb02-v5-0-85b0775f4213@gmail.com>
	 <20261226-regulator-s2mpb02-v5-4-85b0775f4213@gmail.com>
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

On Sat, 2026-12-26 at 11:49 +0000, Jiang Tianyou via B4 Relay wrote:
> From: Jiang Tianyou <jiangtianyou189@gmail.com>
>=20
> Register both buck converters, the BB1 buck-boost converter and all
> eighteen LDOs using the Samsung MFD regmap. Look up constraints on the
> parent PMIC and tie the regulator lifetime to its platform child.
>=20
> The two-bit enable field also selects external control. Disabling a
> buck clears the whole field. The generic enable helper would then set
> both bits, bypassing PWREN on a rail such as the DDR supply on
> Zeroflte. Remember the boot mode for the next enable so the SoC can
> still control the rail during sleep. Use the always-on mode only if
> the rail was initially off and there is no mode to restore.
>=20
> Allow COMPILE_TEST builds like the sibling Samsung PMIC regulator
> drivers, since MFD_SEC_I2C depends on I2C=3Dy.
>=20
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
> =C2=A0drivers/regulator/Kconfig=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 11 ++
> =C2=A0drivers/regulator/Makefile=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 1 +
> =C2=A0drivers/regulator/s2mpb02-regulator.c | 190 +++++++++++++++++++++++=
+++++++++++
> =C2=A03 files changed, 202 insertions(+)

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
