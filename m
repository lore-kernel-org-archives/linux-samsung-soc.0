Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204205;
	b=zM+/puPochY1ixNuOaonqvRDA0ZRfNkYOvnQI4/Sy1qLDg+Zn2l6JP2poer/lTImhA7y
	 WiQKD82+6vzzklX7WGM0iQcuHm4YUgt+CUSxHL8C6RlSKXzubjQYsoqbU/tmU92+WPDgJ
	 SizjJvoqHac73RK3dRgEGDKvCqUb6DVcSmvh7GiMxY8evwbWL/dlkojUqZUm3Ong2MFwz
	 h36rme3yDWJlHhCDjQompQJPC4U+BR+P5IbrNttTwc6b6DVnVkQErlLWd9+TMSXMSqKpg
	 bU7Ga6qETFmUgdlCAHwGiWHphOo+xRhkvHdu5U354eu+Vk3GXxODS7Neq0kMundXvrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ffveN90mQDvbKkXdzfxn4meO/+OebE9UKH+BnLqjdhs=;
	b=xK88npMYZM0MmvlnRlX4lg/tr+XDS8NT43xb/r4pn8RIT8LB8jRqEjJw5cp+IchhKdgp
	 Ot1ZiuEEPrWY9Ze8REqoSmXZSfyyCX+5sRLa7uC7NsUtGZQihikOvJvfF5TY5RBpLpHQR
	 U7U+kGnzNmAaBRJv/cG91BUwIDFDkC28d4zoaRUeBelpRV3EGAYjIfBQOhnjJJWSOkWfn
	 M89LELE9wXLo92hbKqow5LWlBXDWnEHznm9dQUnChdaVpYjYQMwgbcmMYX6XSa6YpsFew
	 FEKff/29KcL4BM6rXlNqHcGq6s2buRrBV+DcaAgGLfo8PwKlCGm6Evyai+PAeo6VB/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PvGDK3SO;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67980606A32C
	for <linux-samsung-soc@vger.kernel.org>; Wed,  2 Dec 2026 09:36:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67980606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PvGDK3SO
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so96956945e9.3
        for <linux-samsung-soc@vger.kernel.org>; Wed, 02 Dec 2026 01:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796204204; x=1796809004; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ffveN90mQDvbKkXdzfxn4meO/+OebE9UKH+BnLqjdhs=;
        b=PvGDK3SOfJJko7o4YrMmyNNSLrXbURC20BSqxd7fx5DrqB9y9hDPfwe4/JG2ZbMLyy
         nulr6ktwg6E4lmyLKgSJHbYT1S1a0jLVSyMmQ+z6b0vgRYhwFGwy8JPIbW6KxQG4cVup
         zzH7g72Ar8MpotTyxzWoKKwwRPy0T6xtKsnYu0quqxJqq93ZJ+VT2lf/QU8AHc+LB1bt
         Ie0Cv5SlPw58/Q9r7CJ9ACTzD41Bi+o8Jk4BSrFrZKZcEX41fZPFP0CyOB8liEOBaQGp
         Y/u+KxFY14sC4z7ds+OHRnDArCZyyccvcRfx9vpf057jH+/i1EGdPBd4s+ChZ5z/zi8A
         5WgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204204; x=1796809004;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ffveN90mQDvbKkXdzfxn4meO/+OebE9UKH+BnLqjdhs=;
        b=CEJxk6kkbuktBdi99vzJT76AW4OtzUKHwdyYbbGYKmN3i9snYmaCu380sofqtBFRYm
         QVnWthNpbdyY4zOiNSGfZUBlbsEgG1Jrq6O9atKrpk7YPQRInwyVFFYYQkEYf0Ik9YON
         W/IgKk/RYlsiYcTIVvx3KQgeIVEMUTUgi0PRkFDvxKhxPB1xJhsLNbFk+6DNDLzIku7E
         3MpWPTwmr2Ql2yM/TS8pYvbnyDv2Ir5KNlyQPQPUzrO/HE1r23a4g3v/XjVMU6ow1dti
         6hYxkv9Ce3Dd1xyjZYGlPTZPDkk8/FnMm+XpqueojKnpRCQBgGSYZxKFU8Q3NGIB0oz+
         2Sgg==
X-Forwarded-Encrypted: i=1; AL+hErFGDU9hi2Q3lxAJD7r/d2qxMe1Luk6JDpjmSPG42KphDHpcmPQxamX3u/IHZVvMngntd+lLDyc4ZKjvTZSiowhF/w==@vger.kernel.org
X-Gm-Message-State: APuU4Z9r9u7k0w8DqOlvAh1jpArQhxBOJWULGPkPHKVQ16n1Mpcw6iT/
	6+GXgw3vP0FcdgrfN23XG4PEmt+AWYY5Q8mDTLUtGGruBedlsdSzFLLzAhwbx+z3x/E=
X-Gm-Gg: AZFdTZeGofz+OlQ5yOTC767qsNBUYATNSlYnEUTwDNE/eVAan8c2Q/bV0hbK6umbf5H
	s1l7wQOHeqoFZgETxbTPSV/PUsrNL3i7/xsNlXQwFHKBsywtz0PmzjfZvIgu/+Qln+x2RlAML8U
	PPudn4oKvEiTvM1jYarE3ZQnBStcmLLOpSZtcfxLIag2K4jge38K9OWNJ/ArUHXNpcfL2Qr+qIw
	oWCZDbX4RKd2HMcuKjedUuUUvfH8RkYOjdDSkElxaBVoP7hWYh0VwErA6q0EflFZvSBqCUfROjj
	eSK3EqdGd0OMcgKnQrEq4sa6690PjPvjRLHxu1T2/csAgJVndvN0RR5gY4EW/ZsX3bZCZ+M7SMt
	HEQV6MXFRK/aGkXaWL7h3VHxn/xcUU27uvOFuWt8DZxlnQIvT+oC82jy6L+vsXkJPLctnpClm/Z
	4ZO0e13kVq78Qiooy0jgOMSCaoWpdOPSMkWvoGasFIAtp0G7xsxMWaQMwvO4g6EtZGpuhdwtBZs
	OyoBY0IL0YkxQizOwr2L2r/Coj2G9t2u9n6LvDVg23lopW4gQyWEbC582lVSziIJSl1yBTP7SSj
	JVDsUlLQShbtE7eHZjL3q8TNYGZ0GuRp9w==
X-Received: by 2002:a05:600c:154c:b0:4a2:1364:252a with SMTP id 5b1f17b1804b1-4bb887c28a8mr775567185e9.3.1796204203864;
        Wed, 02 Dec 2026 01:36:43 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cd29a369c1sm2017854f8f.57.2026.12.02.01.36.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:36:43 -0800 (PST)
Message-ID: <9f5c1c3f0d47629e8d397233ffda1a0b9bf81c5f.camel@linaro.org>
Subject: Re: [PATCH 05/10] phy: google: usb: Set .owner = THIS_MODULE
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Ian Rogers <irogers@google.com>, Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam	
 <mani@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
	linux-phy@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>,
 Tudor Ambarus <tudor.ambarus@linaro.org>, Roy Luo <royluo@google.com>, Joy
 Chakraborty	 <joychakr@google.com>, Naveen Kumar <mnkumar@google.com>, RD
 Babiera	 <rdbabiera@google.com>, Neill Kapron <nkapron@google.com>, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Date: Wed, 02 Dec 2026 09:37:01 +0000
In-Reply-To: <20261130225428.99361-6-irogers@google.com>
References: <20261130225428.99361-1-irogers@google.com>
	 <20261130225428.99361-6-irogers@google.com>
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

On Mon, 2026-11-30 at 14:54 -0800, Ian Rogers wrote:
> phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
> the PHY provider module while the PHY is in use, and of_phy_put() calls
> module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
> phy_create() cannot populate ops->owner at runtime, and
> try_module_get(NULL) returns true without incrementing the module
> reference count.
>=20
> Set .owner =3D THIS_MODULE in google_usb2_phy_ops and google_usb3_phy_ops=
,
> found with Clang's require_explicit_initialization attribute.
>=20
> Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
> Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB =
PHY driver")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
> =C2=A0drivers/phy/phy-google-usb.c | 2 ++
> =C2=A01 file changed, 2 insertions(+)

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
