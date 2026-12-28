Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466057;
	b=v8U+rF/3bsmTKF3AOJttseLCgK/LYFPeevxtfnH6bwvc1zLQkyC8/s1pX4+BizNAhXuW
	 Rs5ZYnf5zAPbfIuljfygHxhI9qgILRdX2MZ6rK4HzW9qiSBkqlZLymMNcF5fTgk8u4uZo
	 RDLQODC2hRItb5NsTxT+dGN6s0XGP5dEBd4YTKxvNM8yM/NUm0i7Uy+zzSBfo/dxG7ebG
	 ziXYkau/CJCOfjyQnB9/J2EEgFUW2LArBpaNfcrDqxGYud26h8yhvxIABbMtqUXtS3xsV
	 uD6r+s7/x2glrTLHOBXpkTCiTK1+urmj5sKMLCSCGNWF87k+HOTwFjteNevZ0j7fKVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=zpHFbDx7jMWuwyfaVRYCAeovAdmDdO5qrU1rjFJCfcQ=;
	b=h5rov1lhrDfFbDr9tyWvffeusvaLph6pYMJF3yXdrsd6htY06wVu+/+x2TcYeF95LYBh
	 MITVZAq6idmChUXp6Vs6UsYAL7V0XEvrFRStDEaCtLa9jcG7X83r/z55VN4IgZ0iOgDys
	 bGRD2SbWlsoHBfaMz4444HeL+Q0Wa4fJWZjj/Nh5KgLZrj8p5p7GnniCApqTNGdaHxaP8
	 kehG3KeUEkqC2zzkRfihib8+qt/u1KRA8+uHgFeLHQvMSMveBIK2dhGKsQu9f31s5aU4w
	 QXWncnzB3411kaXFK0Cdxqqr9pcXryGdQL0+cighxErFm1op+HQUavEaPs23XRREe3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T4qWPf2F;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C66A606A698
	for <linux-samsung-soc@vger.kernel.org>; Mon, 28 Dec 2026 13:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C66A606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T4qWPf2F
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso2921806f8f.3
        for <linux-samsung-soc@vger.kernel.org>; Mon, 28 Dec 2026 05:54:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798466055; x=1799070855; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zpHFbDx7jMWuwyfaVRYCAeovAdmDdO5qrU1rjFJCfcQ=;
        b=T4qWPf2F7qoJkZnBgtkq8dYQj4izvZT9cYBpOfFNYIRNVq3ERUx/c31uSWRXASYiw9
         6vtT7ZQB93DkMDjj//duHZZg81r2E34PsUjgVfOi0VjuJlkIv4D0xVQhb5ulaeVCeQtC
         T/tYAsP3tsKTdNBlAga0pL9rvFH1m03WX4q+lOLYb6ujMn6lSi0UFVDMxexjGca0G86Q
         F4zVdyyVDD6grp/9/enpcG7wmr4d8eXqcf+pC0/1P7biH8Us7YjoJoO9E1y6nem0BGV2
         T9sd+2/0jIYmNPHqajEVqEuTnky4w5sZ4aEZdjXrYLsfbznVLCbSVBIiWePzwNuGRml5
         Cbbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466055; x=1799070855;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zpHFbDx7jMWuwyfaVRYCAeovAdmDdO5qrU1rjFJCfcQ=;
        b=KW020SFcDTD3zyM8mBlrdsWvXLD8G+9JXY2jynBJGn30Zm1r36IG8IOngmPSGOhSIK
         ryrm9vSKTHl5CXNOB0EB5mMz2G2u6iTrM5S/8dIIHXulJ6g6ltVfFxLC0wcr3ljns+7C
         PkGuVuXBDRL/+UM9XkXDykKSSDcGYOI0cXypHKYFGy0fWEXQfgp7MgwnqEB9dmzVprez
         jOH8vHxNo+nJJPVUXcEtLd5ciybDU2JDuAwebhnjWHVAYF3HTGFa2CJYCZ1izKfP7329
         souhJQDnkt9cuZ9EAG/hgYUOMkDho8+xpqMGXt5nYzeCdL1MlaiOSJ644bx0gRjLuTNa
         JMlw==
X-Forwarded-Encrypted: i=1; AL+hErHWt30ShdED4988vpDWn1zYnA+PMd7LWj8ENE4kfpPsSEdZiMnOonZ8lGpxQNqUwdJGo3f2q6hSOkx8rZB6Y92Y+g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGbrfEgPYVgUlUH6K9jMMhvUND1W/Y3d5SVd4uDYf7IVZcwqVpe
	tbxyS7PlUp+BS/m+nF9U+1BwP+zB8VpwNLviFOS9ad6kYMPy22kWr7Bg1ziaNPTwcW8=
X-Gm-Gg: AZFdTZeSzj5UqJfv+oBSPhpDaExbzsuJv7lr7dc//PmeLFDXynlUiNyX36k4+Ht+erh
	7gsEIUAJetzp2nnz6ZPxyM0xzT3ZWCXbA8Vicmy2FPuVM4tfgNQFKnB6ELshwj1lPc9WMMvNNWk
	LTTyznHI2MbGs5MCzKvClnNJYxagfGwUatO+PnZnhJHG0eBy8DGEZ2ZqxmXKGZSOktTdWh+1+mn
	YPwnd76HqlBmb+Uc87Z6+bLKLkYqvoFv9f0OlRbLw0gQ84t0LGXnhaRmWukre6G5KxYaW78x2jG
	yYz3+Qz+cIRe3kieBUwEVMN17YDm35uI1ZKddKM0vcpG3YaGlq9kleei/Y1YYze0/h/gIhb1zSt
	yIpZ6dQUu0ueiwxf9uv262y2XMY1nfcbDQz1uF+kLWSlcL/zacZYG84xllWQ5plJSP9PC/xPdLK
	SglGgOdUaMp+ld5BjXshTpHmeljILqkLrIP3OtXr+y5oC4Q7RJvkGyR6TPK3r3ZuBGJ0QAQxAZY
	5UdSHIUja5KRh8raki/RWMiUY9uttABvSxFASQRvqOZWaMTuVDRnlCN+UazbSK9u7g/fklheYQT
	8oOGQR7UzPIhK7jAlCf1kD1oUIDaln2azWWAiYjOfquRbFzqL2jE71k=
X-Received: by 2002:a05:6000:2f86:b0:4eb:b9bb:6c48 with SMTP id ffacd0b85a97d-4effe8b8679mr30751330f8f.33.1798466055328;
        Mon, 28 Dec 2026 05:54:15 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm5295185f8f.22.2026.12.28.05.54.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:14 -0800 (PST)
Message-ID: <c01a73f9d3cc4600983ac14620982d3f0b541b7c.camel@linaro.org>
Subject: Re: [PATCH v9 5/9] pmdomain: samsung: use dev_err() instead of
 pr_err()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Ulf Hansson <ulfh@kernel.org>, Alim Akhtar <alim.akhtar@samsung.com>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,  Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Marek Szyprowski	
 <m.szyprowski@samsung.com>, Peter Griffin <peter.griffin@linaro.org>, Tudor
 Ambarus <tudor.ambarus@linaro.org>, Alexey Klimov
 <alexey.klimov@linaro.org>, 	linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org, 	devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, 	linux-pm@vger.kernel.org
Date: Mon, 28 Dec 2026 13:55:05 +0000
In-Reply-To: <20261228-radical-important-badger-830dc6@quoll>
References: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
	 <20261226-gs101-pd-v9-5-82aed26e3e52@linaro.org>
	 <20261228-radical-important-badger-830dc6@quoll>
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

Hi Krzysztof,

Thanks for your review!

On Mon, 2026-12-28 at 11:35 +0100, Krzysztof Kozlowski wrote:
> > @@ -50,8 +51,9 @@ static int exynos_pd_power(struct generic_pm_domain *=
domain, bool power_on)
> > =C2=A0=09pwr =3D power_on ? pd->local_pwr_cfg : 0;
> > =C2=A0=09err =3D regmap_write(pd->regmap, pd->configuration_reg, pwr);
> > =C2=A0=09if (err) {
> > -=09=09pr_err("Regmap write for power domain %s %sable failed: %d\n",
> > -=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 domain->name, power_on ? "e=
n" : "dis", err);
> > +=09=09dev_err(pd->dev,
> > +=09=09=09"Regmap write for power domain %s %sable failed: %d\n",
> > +=09=09=09domain->name, power_on ? "en" : "dis", err);
>=20
> Your patch #2 seems to change it, so that should be squashed there. I
> wonder why I did not suggest it earlier, maybe the patchset had
> different layout?

Patch 2 essentially just moved the existing pr_err message. I'll move
this patch here to earlier to avoid touching this line twice.

Cheers,
A.
