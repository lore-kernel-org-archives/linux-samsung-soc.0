Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034905;
	b=YQ2cjReAVO9XcZlybfAK3mu6DkgVeTOxWqPZNn7pDyxG+hrwJLDwxsiHGQ5PaUavFVQ5
	 xipNReIEzq6ZD6H1SBN1Kwaax5pxTQdX1uP8Hw3cWdsWXGmmxeZ4X2dmu+E6FgRGTaMr5
	 DhCJGX5N+uVQnS/ochRjS3vKTkcwkvVulIUH1uMmJ09qo0GM7mxAIEjnpeEDDEBNdk2VG
	 7w4um5HaP16vgu/5rDpjA365l0492n1TnGX1tGRz+u3tIe0QKe7qw4iVcgLYXTpluFoAx
	 vUj1zjwHaxqaib/9KNy2j7CSvlCy5TbsLPbxy//wM2Ucgc9+9/iX1x6dctnNd1DVRZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=kNg5GedWbUP5k5dNizTIwaym8778ragtOkGpfhaHzVA=;
	b=a3gFHDYdm9h786bTYZW2CWKGzh/ymfHSMdjAcz05yQ8Jy80WcBOBdWj4JloeZ3gB1Riz
	 hxah4lMEMM79KF2JYzEpTab+2lOz03Se6rjdUJiN4WmV3H7LIzSL4ahBdGL2aff+58TrQ
	 NVFeBk5GRE1fqeOUgPgpuAqQZizlD8L42p4t1NihIHNodNXQ6FnQ3ejeONfCE0xHmDiKT
	 ZJXfVm4SQ9N5wROerSW6gx1eELcb3W4uMvi9fd+r3wPr5hGBI/5NEWRx/jkzbXCbFg8aA
	 FBgzYOG3rQXty0L5FYNlceHg4fovkGyvtEjc53uozDY7EfWS+Xl5O1H77uuMAzW/Htg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MSuRMBTO;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1858C606A336
	for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 14:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1858C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=MSuRMBTO
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so10085225e9.1
        for <linux-samsung-soc@vger.kernel.org>; Wed, 23 Dec 2026 06:08:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798034903; x=1798639703; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kNg5GedWbUP5k5dNizTIwaym8778ragtOkGpfhaHzVA=;
        b=MSuRMBTO4BL7k74OeRTc/yLHkHnYaOvbY8hFPSh/wHcnJLZBtA7FihWG3DolGw5Fdq
         xHvu0+nt2r2pDYL9cbj/0RYn2REmJItiDoEmqDWkijyV0B6BkyGwwFt1WR/2Lv/smvAw
         58o86PGz8ve2Bur+JDRUIrUr55oz4BBTCjLPqPNGsnQI6pXuoLetlBAudL9ffDY4kxpd
         YNp+qO6AodrmFOPDZfD2JY4QJW1C1va6lomLg0i2AFG42YkaDye+E4muaCOv4FENoWxw
         zY0+MBmLZxzvTnN20Bgx2VvFE675uddHZI0ROMzN7Z08tqEauw+FkWEVwCiDT0eoaRwi
         8YgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034903; x=1798639703;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kNg5GedWbUP5k5dNizTIwaym8778ragtOkGpfhaHzVA=;
        b=c0vyP/3SrAaBQDZUwmIuZoTIehyqZZJjdsrB3Fm9f4nUJsiVOJZ+Doy9QvV2hgPneW
         7EawemryDQJ1Zvuy+z9o90RQLDEs2Ju63+bPShBjVvzcsKbD9olMokJ38tY8nhUYPyzD
         WfonZeGtebkly4mc2Dti8fdAxhCfdnnhJgsgUzxE8gdBYRSRrEQbKPf3PWcTy+Qn6Q+p
         AhaZkTRIIs9XByjc6YMPWmXp7xQF88MjlK6Gxx54tTWqCKtkHWF6hCP/HiCiA1u8RCRw
         u0+JsQ0rprBq+Be4qltLMyAOglkTAKay+0rElOavEiavzbSSKzizPK/3moFsGCkn6xSI
         CH5g==
X-Forwarded-Encrypted: i=1; AL+hErG/tWOORPLqO0nTqzxWU2nlapKgdEPFoa8FGFNP7Q0jmymIhXsgOtTCH1Raofd6msAjgbAT4O1WCp3F3IUWiKYRLg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHyN5Qe9tdmmYcWFW118fi+t/NOu6zWIu4WWOx5MbWAkeAIJdWa
	vetDCvv4jDykQjvtVXxLNQpjjg5DXyg/xm1ChwLOvfFVyUGuzUf2e8OGVyAKpLUDYCE=
X-Gm-Gg: AZFdTZf29LucxRMWA9BMaVjakw2mX0nPT/JAzzMyOZyJ6Vo7HEjmG6eSPKK8LfLERdw
	uD5GkVyGHt+GwF4YxYrF2JDv2+uIEKWjS1rvQgUPfHNRl23gIjk9UB4LrTzA7WQiIRS+NPcwIrl
	npe/HYvmiyClw5vIdDaJqn3Upn8urZHnlHaAiTeht3TyEl1wW4yc1jlnnnYVBDsm7OCyq0chWNC
	ptyz6Mi1Wgp0WrLmpDnl5QZpV4V9zT0o4yL0SR18ELryniIz/kxzTo974mz/Lg2j2W6Wo2h6+x6
	vBL4W2E7QY3kOJuzO4u30O4V1l9Qxt44zPLn7BtYUYExLrlON9NW8SenTObhp21Se/0K8XW2LI3
	8sM+1l1Sb+KJho72xrJ09i3D8JPYEj+vZwsqT/Lcr0Z/3Ix2bvUjdbziB6+eFLONyKytjhFV9Md
	pXtR9o4t+LXicK9NAeYILODkuU+7taqQDEqlS5XG8I7ZpxJNiva6PG+/GdvbpV5rgMFlAI0j+sY
	3mSzfwSteuDsM1+Gc2y8nOX3UcSpEvwLj0t0XF7p8nX74Jeg20ZnA2m4Y8ONsnDWAqdRSKX+KvC
	L7PZjbR1CpqLATJLEl6W8m54V/cymvmHqzIwwf+HAyUIR0q+mVLypZY7
X-Received: by 2002:a05:600c:6016:b0:4bc:39a6:e418 with SMTP id 5b1f17b1804b1-4bdcf8b9317mr74964775e9.28.1798034903492;
        Wed, 23 Dec 2026 06:08:23 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm21902571f8f.6.2026.12.23.06.08.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:08:23 -0800 (PST)
Message-ID: <4f47f7c134e9184df8bc10056172a8804e83bed7.camel@linaro.org>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Jiang Tianyou <jiangtianyou189@gmail.com>
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, lee@kernel.org,
 broonie@kernel.org, 	lgirdwood@gmail.com, robh@kernel.org,
 devicetree@vger.kernel.org, 	linux-kernel@vger.kernel.org,
 linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Date: Wed, 23 Dec 2026 14:09:10 +0000
In-Reply-To: <CANiBRxdxe7OSKOeyyK2NCR-jWpgRL5xWtQnoJvWhQX7QhdJW9w@mail.gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
			 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
		 <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
		 <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com>
	 <6b9249c94c4e036fc1d9bfcf506e382f13900314.camel@linaro.org>
	 <CANiBRxdxe7OSKOeyyK2NCR-jWpgRL5xWtQnoJvWhQX7QhdJW9w@mail.gmail.com>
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

On Wed, 2026-12-23 at 05:12 -0800, Jiang Tianyou wrote:
> One small detail: since INT1 is clear-on-read in Samsung's vendor
> driver (so ack_base is omitted), would you prefer setting
> .init_ack_masked =3D true on s2mpb02_irq_chip so regmap_add_irq_chip()
> performs one initial read of INT1 to clear any bootloader-latched
> status, or keeping it omitted to match s2mpg10/s2mpg11?

Yes, setting .init_ack_masked =3D true makes sense - it avoids
a potential spurious IRQ_NONE during probe.

Cheers,
A.
