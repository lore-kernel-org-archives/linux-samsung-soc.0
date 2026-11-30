Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032639;
	b=HMXHdhMj4RPr7hdtXiKD3ZMHu1Dkulb4zTu1WiNZ7eOqqDyYvAEh+jYqDk5H2ixPrsYx
	 ea+YAFESMCHyWXHCVv0XxIv5/hFN+elqjm++L5w7EMRXJk8SkNaAufPKLlBrdH+nsjp/L
	 V/feHst7Lg6lYr6fFEnpsiQuBk4bFCUePlSJLQjAxRTThr54x2ozZF32U6o7MAosGT9Ey
	 4Q3kO8yG2p0KXfwwcrs2IJzZNJHe/MLbcyLgNivhzeuqI45faxqUQ+olXO+knUrDRylha
	 75aW3mXt2zF2GbnongiOyK0OLxp43aUh//ykW/1aPHDXoVR46pXe6a/FjhxzEm1ovHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=iK60ocFjEAVHc6Rin0QYxQpkGro4UYmt60daqH/xH9k=;
	b=VTHlLbDqOp/OXc91Amr+nnuwe3aBsCSSybh1P+iFJ/I8C5jDuISP4GR6qWc/U/+mqhE8
	 ROZUVDlttEucDiB4LjMAI8MEGY3bMYsWYMojIDXEoLWhJ5LXjX/7PtQW4E5Gou6yc13Ni
	 x2LGTn9PwITFDBwxYnBW2jHAb0BudkSf7kAZ+9gBZL0/pkENNry6BoUV2s+VDEESP2jOc
	 WyyqdhaFxhwJb6kfZQNYBNO9o0OmbMwodPlWAC181jevB1UGzBY0ffg1W/GtwnMKv38aR
	 VGHKjd1na2ZtvWzgDebDR1s4Avy0o+n2j9lCOh34xp61aJJmdXO/rtl+KudtEXji4DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FlvEDxRQ;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958DA606A325
	for <linux-samsung-soc@vger.kernel.org>; Mon, 30 Nov 2026 09:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 958DA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FlvEDxRQ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491971ac844so8904134f8f.2
        for <linux-samsung-soc@vger.kernel.org>; Mon, 30 Nov 2026 01:57:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796032637; x=1796637437; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=iK60ocFjEAVHc6Rin0QYxQpkGro4UYmt60daqH/xH9k=;
        b=FlvEDxRQvSnxStMmR90EdAFWTGggowORGm5tIGMwPaSm2ieHAJeHBWDx7zXEr8WCqn
         3/VihOM9FOd2kv0/BVHD7IPtVTaZZkXNfYzjdOq3F1+ExyzRTy+ct8CyZPODbfE5WQtw
         ae/sZY59qzfezO7vfXrOE4Bo1S4zcNUB1N8TZh3Vy3ThcyU3F3qsIqSaf+MiUoyvwtNj
         W01WixuRQ9T6htOeRdV1ru59VCq/kpPqgFQeGXrbBmi8SCGhqPiO8QRYn7d47fZXdwv1
         mWJH+q/HHMYZaZQqLwAYZfFbX8pb/8sajA3DlxYmMoK3yeRN9ndf0fNrAtzgDLxxVSiP
         CcSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032637; x=1796637437;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iK60ocFjEAVHc6Rin0QYxQpkGro4UYmt60daqH/xH9k=;
        b=nFwhULed0j6XL8Oq+7udZyUEoiRd7klGeITyf9xiIpKENA04TmwTuma+21mFBDywlp
         b3/ADH/6MceNFUd3xiXX4+Bn1uetqNusxZMKWt5SzMiekvyfAxLgiu16/jb3WKXnS/aP
         RdhDhB46s/uf94dwQUUFf2995GQdwJ+t+qt5xbX1BIW0/td3mDBdjHfij5HoO1txip7M
         G5MVhiQpgrxiBs9kkRzRZZBFSbuaGeyk0NWSr0Y+hZcEHci5Oz44MAUojBQDYGtCVEu3
         p2BJjYbiPjZitrf3EzQuTgQdxO5kvWFyrF61B+VCUKaJM2Dr9vn6FyH/vWLXZKwmYGLK
         Ghrw==
X-Forwarded-Encrypted: i=1; AL+hErFDJ5zkTYoCa5/0X5dGSui+FDTEJq5vIp/q2zI664+Dm2o8OoUgCbLbpiDrnNru/q6KCMTf3OUXS+qiEAgRzPBg3w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/JL5Yhw81INzaHsuBjm7oajRloQFa2FlxJGuE8EKs3YLGTBt5v
	uAJBAM3q8ycfjTPIgpYwJEGk6qH6Cb6RXjP6AMCzWLeuNEpqkObnuQsZHgs/T82ONWY=
X-Gm-Gg: AZFdTZeQNQtgVy+v8Zi5UqXqKm1R6dgocn4kQQXoa5QcYHcOqBjJOf5XTHeK7q8X2aG
	43ICwRw3BslJzOsljtSdJqK5axmJKRqqz1dWy9op04nrH2yXB3JhGdTjVHsFcvjiVhhkgZVBa1a
	riTirsavZFbbcn/8CJijuSD0ngbE5sfA7SGPkfcDsUBVzu7pYibo5hYocMGQvVEnZgT+DmgVFfu
	mXwqth63neYJ09OJjWlAJQdSSdey4ERa2shQIQyqYR23yMXM2svuAwE96UtMSh6fmz8nnCumWo8
	fSv+/KOjUZWPwWUBhlqn02KiOaqjJD+MQ7sCY7jFCshlv2qlOeP2UV/MBIyPIo/Kj6NfEzNlEW1
	S36l7cMOiE2I0pL7O5yAs7D9NBYV9pMwX80hRYx21JBF04cEHUjmzcMjemlE1ptheZ5KPTx5hiO
	El+VCyxIy6M+H1mlp9vmpguqGpcqkkX5kssrBhBrnK+n0ZSRRzNydYpYs/J+TTHJBVyn91Q4qX/
	M4KI5WGcZr7uyGj4aI88XZHNlqByTF4xvmxaNqknoz9z88SvsXdwPMyhhoA1SxZmV9XjGjbTsdg
	OI8EfE3YiBSAt4vw/AhWX5VYNSxuT8SK8Lw=
X-Received: by 2002:a05:600c:638f:b0:4aa:2339:a375 with SMTP id 5b1f17b1804b1-4bb8880607cmr628677485e9.13.1796032637155;
        Mon, 30 Nov 2026 01:57:17 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm781540715e9.2.2026.11.30.01.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:57:16 -0800 (PST)
Message-ID: <ff91db46fb6a98d3f600f1e7553d544416318554.camel@linaro.org>
Subject: Re: [PATCH v2 2/7] Input: s6sy761 - split into core and I2C modules
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Lukas Timmermann <foss@timmermann.space>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
 Peter Griffin	 <peter.griffin@linaro.org>, Tudor Ambarus
 <tudor.ambarus@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>
Date: Mon, 30 Nov 2026 09:57:33 +0000
In-Reply-To: <awz3XATT4k0l4T0Z@google.com>
References: 
	<20261128-lat3st-google-raven-touch-upstream-v2-0-1be5c1029087@timmermann.space>
	 <20261128-lat3st-google-raven-touch-upstream-v2-2-1be5c1029087@timmermann.space>
	 <awz3XATT4k0l4T0Z@google.com>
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

Hi Lukas,

Thank you for your patch! Great to see others working on Pixel :-)

On Sun, 2026-11-29 at 20:12 -0800, Dmitry Torokhov wrote:
> Hi Lukas,
>=20
> On Sat, Nov 28, 2026 at 02:51:29PM +0100, Lukas Timmermann wrote:
> > =C2=A0struct s6sy761_data {
> > -	struct i2c_client *client;
> > +	struct device *dev;
> > +	const struct s6sy761_bus_ops *bus_ops;
>=20
> Would the driver benefit from using regmap instead of
> hand-rolled transport accessors?

For an example (there are others of course), commits 5338709089b7 680ef5791=
5db
did a similar split into transport and common code.

Cheers,
Andre'
