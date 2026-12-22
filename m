Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.231.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797955784;
	b=syi4Id/HVYcEEfaOSNEqIO4mVYkJUH/r8aTLWrnvC1Ba/JkCD0YBRJYWKoF8uTlhfwVz
	 XfHVgbfBxdWMuuLyqfa7nQNV3BpRl7EKqVB3JJR3giFiz+MsxqNTPDbiqxft8CKAy+Btu
	 JZY33W39mxjuhW6ZWtZICWc1+JjvN4gfMjCmk4/8mjkl5ThI6v8r5JSDVTqHcU1UJCOLM
	 PYTjCwwMda7Rp+zRrcx9dKAhAfCmNDHDVJqRNJrl7Y/04vRWMXSoBOVnRcvM/BXz+SK0d
	 bmqR1q3jUfezXUrQ0EIpCQXP06NpB6tTuuLswnKe0TopFx7l5z6SbUKAuLUqJgYX7WQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zHC9WXy36CVU4yshE4/p44W1hxy+jJ0xDfzdfL93HzU=;
	b=lfB6AJP2jR0CAs5gIOtcQ6JslbjUN7tYIB7nrP5HKpXRRPMOt4eLI6svdrPA7sMwnJEJ
	 BS/MhZgWKiYjcYIEOew0jbNezIb0Yq2mzYW8/ukY0Le0FG9erBCvsZHSam/wEgQ/VmIMn
	 BtlVdxC1f/WxPeAWBCImvIGanb/4RRLc0+RQUt75N5FNfsPpCXGBeoIB0zAK2+TCYqNIj
	 nQEjzotB3pkQ+wHGQDgnlAsrExWP6Gaxp9yw9ohFLrhYmtXzQ9+fDgGp0Kg9+oqjIdQnN
	 wDZ/jumFb5SF0MH9Ii4Kx+K6eJNFluC15NgPsvnRihBsVihILOQrj6HqFo6XBUrN5Fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEYxgO3y;
	arc=fail smtp.remote-ip=74.125.231.135
Received: from mail-oo2-f7.google.com (mail-oo2-f7.google.com [74.125.231.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DB3606A334
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 16:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15DB3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEYxgO3y
Received: by mail-oo2-f7.google.com with SMTP id 006d021491bc7-731e4b96d43so309675eaf.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 08:09:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955783; cv=none;
        d=google.com; s=arc-20260327;
        b=UF3zAF+dpLSrUcUfJZUNA1+PegtZzyuQbcEds5g//2Bi63nojJ7cJSZ405hz3sz2NW
         TD8X4Qi3rXXrqnAXd0YRaebbW3eGIW8iWgoeQcY9IXUgAfYY7L8eesi6zP4CWOKzCjQt
         +071xDArTWdUO8GLPX2FPpPL8Xx8CZejgBhbYow7BTTKuKDP3onGcbV+SAl+hcWylvqT
         T4Dykja7m8MMWc/GthDc0iFUOcs5U0t9UKc05TogmPjdk61mG5U3sQnVJ/7WfQh2eIwQ
         YqYmFnXViYpjvibGbn2vg6JhwSWMuU7XtW7RQxL/UHYXE1W8Kb01U7FrmU8NiHp+OeA2
         jdBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=zHC9WXy36CVU4yshE4/p44W1hxy+jJ0xDfzdfL93HzU=;
        fh=3ucu2fkoT048TYxQkCE9zltM4P1mC8XB+eyuQws7bNA=;
        b=Tm25gjN1ZZsBe2hIGQrJutsH9xRtuEKmbj0seRw+XoL/Xr2J7KK0l2jvCTDodq3SRv
         z9SZES6Nstik+AvFLUJHebY2MCq5uWGfzEXo+CQKWkJ8kuVTBHxqyUnDJcHkzCybDwr4
         aVj3LjTl1xT+Uv/Axx/RXTWuNuTEwtqiFl4T1Z2hsVDPpW/m+2/Ypi/caSU0U1xP50Q0
         w/Ntyz5aE6t6CJScfkZrvjcWcdFeWSHiANggVjq+G1V+O89BG9lyYqdmDSXxSmYsZLLi
         kd74MswKAK9H3pt+FjresenkUM6chHH1wXn0sN/sOhl+1Oa6FScRLKKtEfe2OWlP6yUY
         0wVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955783; x=1798560583; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zHC9WXy36CVU4yshE4/p44W1hxy+jJ0xDfzdfL93HzU=;
        b=cEYxgO3yvEH5YTA8qDNGPM/k6zf2v+LMYItQXnlNDvin52Bk1pQhyg01HJ/gLb2LMd
         ERFcYsG3upRdhzdugt7snRsX7KDT/qYdOViYkcvxfuWmt4sgQXNhxRBXeBhsyu/3aTg+
         tv1va1L5wxOdvTgEZxL+s+WPYlLSw8aNxXSm4ORieVYTFzW/DD0CHgZ3DecFJXFjKw0i
         Ya5O3OuRwBo8BCjzVAzV+14MqnuCaFOVONM+WpaSIa2QGYxmo/okWDMEWSPLbZeU+lvL
         sK0uOfgnzf2fVYe+tCqstTtiRtoWb/ncfgp5XPnA0K1Bg4neOiUzAtfQlwGht9LOBXkr
         XZfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955783; x=1798560583;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:references:in-reply-to:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zHC9WXy36CVU4yshE4/p44W1hxy+jJ0xDfzdfL93HzU=;
        b=Z/872Pf+LlOLulZwU+zhqOUeOIwmqOLo+ynupBBLgYPISI0JEu6WF5D7hHDFZbB3OE
         BBsZUpEdP6IboGrRbnUSngieVXUtFHmpJytDxzjJ9vVmieY86wC+fcdv7wnRa9RfbwA4
         ydJKwH8CMRVvZRw/hs4mqKfbuND9pxuf87bM+tZ3tDRabyILERxerC9oLZFr08BEr5pu
         pxw+XYFj/nlispX98e7O9vAV7y2K9viRgkIuLxLQUoy26pz2RsXIbValO3HPGykEhthB
         1XpblCnvhIJYmpW03OF4HKWbv6/RnfY/W8vKvw7lQficuEa571aDJOk+0xaNVMpN3nHR
         DBlw==
X-Forwarded-Encrypted: i=1; AL+hErEiIgL7fg1ZYxXrYY28ityKhWkqunzuOZngQHHxy5r+qC/ZAhgJ2xp16xf7PfbprkU/4XCrYdvJBJxz7DiXtEX9qA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFBl/p6E/id9ttPhIETua6FiYAAisndB2tiyc1+c01NtPqX/+hF
	1qsN1BWHJ+FoNjv554g5PKDZWr/rhDqoxkgEjnAh/5y6q3KX90+nqcZJu5d/5D7sDCAC2S3c8FM
	vlI0LX0yn7FmvpB9zYtvtjx/4t1xbUXI=
X-Gm-Gg: AZFdTZfobhCFuS3VP6OLdyC4rjapN9gz9brDfKZr4Nu8ZOjvLWqWlIEcORmPwQCPaXZ
	G+J9nDv5qGkWcOAoRgnPWjV9yj1hu3RMEZzN0OdI43NGNoU4tzS+gtqRbTZ8BaqLfpNhCCU3EQv
	JMxbKqdlsHYyKi7MhWNhMBDgCphyf0WSv7YT9iaLRFFondngaX83kDZuzS6pcy53Dq5pxGNayAX
	ZAqA+FVYQVryvu3YHXTnCAhoMGKS0At+TBXafD7nA3DraeGEI9/LpMiSx5zCiE1gWNsW9arPej9
	AOwyDYCEYck0fohCt921t+Vx8OM4/9F+BPWjiIMBrOn+adkMUPsgjimKgLohIcm0x2aMwHUPAOZ
	BAxbDgejCzkfo5J7ipU3iQbCDShZNLZi5TWwlprp/yITZB39zUmY1E5KB0A==
X-Received: by 2002:a05:6820:6ac3:b0:71a:fcbf:2473 with SMTP id
 006d021491bc7-73ac505d851mr1859792eaf.40.1797955783090; Tue, 22 Dec 2026
 08:09:43 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:09:42 -0800
In-Reply-To: <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
	 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com> <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:09:42 -0800
X-Gm-Features: Aa3M54qkL5kwtALx36kuS4hY1UOr1W_4jV9ofooh2WW6nFXJoYMffSPTf8INfsU
Message-ID: <CANiBRxfM4Edo0YRWFeyGUQqrB1J-WgJkdSrbnUoj9-Jg0-Wouw@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
To: andre.draszik@linaro.org
Cc: krzk+dt@kernel.org, conor+dt@kernel.org, lee@kernel.org, 
	broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andr=C3=A9,

> are you sure you don't want interrupts?

The chip does have an interrupt. The Samsung driver maps one source,
IRLED_END, to INT1 bit 5 [1]. The regulator driver doesn't use that
event. The binding describes the interrupt line, but the only child
I register in this series is the regulator.

I'd leave the line unrequested until there's a consumer for the LED
event. In particular, the parent shouldn't disable the line during
suspend when it hasn't registered an IRQ chip.

In my held local v5 draft INT1 (0x01) is marked precious in
s2mpb02_regmap_config so incidental reads don't clear pending status.
I haven't written INT1M (0x02) yet because its reset default and
interaction with the flash LED block haven't been tested on hardware;
would you prefer masking INT1M at probe until an LED child is added?

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob=
/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/drivers/mfd/s2mpb02-irq.c#L41-L43

Best regards,
Jiang Tianyou
