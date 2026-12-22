Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972638;
	b=ndm0XiD1ZIcnh5BbuQKkuyhFqTnxI0KRiXrKz0pPubr7mpOi0c8/vGEYZWUsoltPmXHN
	 ZJB1Vik5Nv5c9aC8yw5+Z2jvgavFo9+kAthpxGHNW9akzbT3HQCGFiBp8qfjDceDruGl9
	 6lLfgyKWXyVTNbljLMN9HOBoAybybJVII5DAyqzo2theIeuGYD0ujaf0mwITMoYLGhuVF
	 bnGu4NRv3eIPu7PwvMYlWY3I76cZzpUKZmdrutRVW0N4BXeBAxGt5F6KEvIEGQrL3eQHx
	 G/21SC3+FhhWwdiJKhH1+DeWch6tg1+gnGEDXQdBgYtmOt+RT8gjlxggP/3yNcWbauQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
	b=cpeekpB7vgiLnoUIhB2ndbxYrNFpj8W4PJ0hKbqJnaH8yAcW2rDxSU/jjh6vnvsftENB
	 L2rHTIeYrYBFThCbEIeG5whbZ7MAk6/E0PFn7VkuxKOT675yBQWpWNggupg+OPs1NI/JJ
	 Gev7tTZ1aPgvjnmEKd5Ij8KnOLHZjZUS4jw+vUunvLMoEeWjg+IzwC39wEpWJSOkMJp5J
	 ktAd39+cZWAI7vc0/1j02+jT3noFr0UluZS4/5Kh1+7CcNJZkEZi2zqrptdihD3Rnxfxv
	 ugZeprEjoPWH0oxHGZXpUM468/RxT4pk8zG+wlpGxvZ/CGkYN30rrGhTF3Tv4plf+2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=npyWqR67;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D618A606A333
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 20:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D618A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=npyWqR67
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso737428f8f.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 12:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797972636; x=1798577436; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
        b=npyWqR67qv3vF0i7djuurDb6QcSbyDrIfHMM8MqyMXGPgG3Ns9hBp76rjnY/xoNrxO
         XkRaULsNAZf8IRtD5JozGi1q1ZYgTteWKW2JRYaASIXc2NnI5liu9axZwUr5gyL+Z6qO
         DMDHenG30EKdXTjwEZukErmTNUB0oW2hUp07Hpo0TH6y1f3oF7t47e+fFjfWQ3IT2HKs
         Wyjl/z5B2gJV7Ox3aFI+ZO9Q6LHaWIjgN4s7e5uIHgnvRj9pwzjY4pXL8NPaNc/ydn8h
         wnqwiDA5I0SSmO/XTpsyRGFJZcA5fqtQuBVcwak9x5AQ7sfvhecbMlWAeHZghheVPnL2
         atRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972636; x=1798577436;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
        b=prJixWCd+ddo0UiR9v96TXoDJVx9IWZnnMVcne0he71wI6vg/t2lStFvUqU8E9Mffh
         lvPEB861UdZ/MyIMCqmahkAg0OFIpwOWe93+xsGNeS2UDFWjIRaBKePhWmdaI7YG2ME3
         aPqRpZL9iKASfzq3xjsaFCrfMMBdV0LGUQOYfx7tJIkYiL8vkUakrRktdyxTAQa96Vbv
         Fnw+2TJuWTgivAO1aO1N+YPHvfwaGm+NQsz8YCqlrvBa1KNtFEBJEFdJPLHipHX5uDRI
         617W9w6urZWGpJmNxUbofdgw5xOU4nmQMpXJF9W8yrPIzv+k1apbknbY1IP8GNNlDEv9
         2DNg==
X-Forwarded-Encrypted: i=1; AL+hErGWErRaOJerA3d9iWpNaO72LrY2Sn9VNB6MnWfIg65hsR3KExpmSNwsQUyvHGJjfGgv6yLR0uwov9a/dK1+k7K4VA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE5sB4LbSkE/cDaKpxTC07NCwunkTP79e85IWiRdOGyYt6d8uVN
	9aZDGa5LCjVStNv/D+JVYvhM0ns6x0buzS6JiutaRKRuy28sFy18VPMLOgJUbmoTN/c=
X-Gm-Gg: AZFdTZdaNhNLiS1RB84LH1Fp0dVvgzKzlECH4IAh1sAiP5XGy2M1YXL3uM+lC6rAAzO
	tjz8j6Ol89XxfhRbPh94hsvm41zck0s+Iqz+PwsF5TKLcIjvrJ/+zNszI9stJomb5Kq10+4k4kN
	u+udfzr1YjOl4tSRN0WWaRv4j40L/TzkjlyFN+JNk+BpceITukzbYBAUmaABUNw3gUlZ1lreHnL
	sdTVvl8TcHsY61Cmf0HDF1Nj2um1Lo7K7SrvU7mP9LXskqwBjUtgbuIwMBRYVnCJUjmuymNmMBJ
	0/j764jth7lJASbYX/rx6sNFPbOIm1M3y6ObVyUzNvWXNx2EVVfGZWGW+WJhvoEMphe+yv68j8d
	B/0C/HabFkY1uFNY9qxdiWMyVasrx+ssMUZhpD/9aajx1IWIsgPWZJaHCeurYp/5bRRQJTx5sI5
	CB51MTYf1NWn8GbOA4rOqiYPDldZofStzVU6QjddcGQZcq4DxpGmuA6wODIOZqjJ/bl8/OFVsZD
	QS3C/Erp3j5YGF0HdAqNzK8n9tmW5Wsw9yYREzFhrSSX9OEQu7UdaGd7uE5XgAhLHuqRo+eJoVD
	dhzO823AFX15e/wSVQa7YGB/zeYeix/xgYKqeU2tIeXvLOMkSXQcPCI=
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr61525965e9.12.1797972636152;
        Tue, 22 Dec 2026 12:50:36 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm26651213f8f.59.2026.12.22.12.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:50:35 -0800 (PST)
Date: Tue, 22 Dec 2026 21:50:33 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Larisa Grigore <larisa.grigore@oss.nxp.com>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	Asutosh Das <quic_asutoshd@quicinc.com>, Can Guo <quic_cang@quicinc.com>, 
	Pedro Sousa <pedrom.sousa@synopsys.com>, Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
	Ajay Neeli <ajay.neeli@amd.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Wang <peter.wang@mediatek.com>, Chaotian Jing <chaotian.jing@mediatek.com>, 
	Stanley Jhu <chu.stanley@gmail.com>, Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	Heiko Stuebner <heiko@sntech.de>, Orson Zhai <orsonzhai@gmail.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chunyan Zhang <zhang.lyra@gmail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, imx@lists.linux.dev, 
	devicetree@vger.kernel.org, clizzi@redhat.com, aruizrui@redhat.com, eballetb@redhat.com, 
	echanude@redhat.com
Subject: Re: [PATCH v14 14/15] ufs: s32n7: Add NXP S32N79 UFS host controller
 driver
Message-ID: <ayrhfWe9YcS5ggNy@monoceros>
References: <20261222-b4-ufs-s32n7-v14-0-3de35659645a@oss.nxp.com>
 <20261222-b4-ufs-s32n7-v14-14-3de35659645a@oss.nxp.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="26wtxk5j2ktwlu6c"
Content-Disposition: inline
In-Reply-To: <20261222-b4-ufs-s32n7-v14-14-3de35659645a@oss.nxp.com>


--26wtxk5j2ktwlu6c
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v14 14/15] ufs: s32n7: Add NXP S32N79 UFS host controller
 driver
MIME-Version: 1.0

Hello,

On Tue, Dec 22, 2026 at 12:34:04PM +0100, Larisa Grigore wrote:
> +#include <linux/mod_devicetable.h>
> +[...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. You can just drop it as
<linux/platform_device.h> already gives you of_device_id. That way your
driver gets less unneeded dependencies and working on removing
<linux/mod_devicetable.h> I have to handle one driver less.

> [...]
> +static struct platform_driver ufs_s32n7_driver = {
> +	.probe = ufs_s32n7_probe,
> +	.remove = ufshcd_pltfrm_remove,
> +	.driver	= {
> +		.name	= "ufs-s32n7",
> +		.pm	= pm_ptr(&ufs_s32n7_pm_ops),
> +		.of_match_table	= ufs_s32n7_match,

Don't bother trying to align the = if you don't do it consistently. Just
use a single space before a = and not the tab and space mix you chose
here.

> +	},
> +};
> +
> +module_platform_driver(ufs_s32n7_driver);

Typically no empty line between the driver struct and the module_driver
macro.

Best regards
Uwe

--26wtxk5j2ktwlu6c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsq4pYACgkQj4D7WH0S
/k7PYAgAqLTNAG2frv8awollAms3Ll4ImdsdUrT43OpSCcn2zpDumSuiWQG1SJLO
aUKtsojU48bELaIz8NTiLr/TNN6g/SarzwEOG66eOtqwFA3tj7eCPrisXucMcILC
jVlJxGedzpGrBMxKQok/IHtacpr0735TyUC8iFsaqtZafCE+wJEoyCtNuuepRBFG
og3UTpVFZTAfth2TT/EzHwVpwUq/M+lDLZgJnsVV7XTf0kxWhlaQmpqFM8ONsTBo
lU4f1gkktu3+Q55suJwbTdQIc0xcfSpNnIuB5242peYO2SC0M4fcHlr5LbXxDxXv
JUgcN8efHATco0BAflaH83kGBABl4g==
=L+bF
-----END PGP SIGNATURE-----

--26wtxk5j2ktwlu6c--
