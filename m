Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608815;
	b=vCJIv/fps3Mq4amA0boURC4wr+Ev9NoYntl3qTuLTmf1XOdDxCSRbN5giU89bbUAOu8x
	 nAchsVRnCRPBDMWkkbnboQblypRS8HB/VnFIHDjlxQB2mDkYMZES4D7rSwIXqu73PPgEJ
	 odK0nMR4xpiXSQw9JobvIoXBnfXmAbqN3WGhOMuFNzL3wEioLUkU7jPaDoiMEKDABzl4W
	 Zli3gqDJJn4rk/4iq6c+gPoEjBhLh+EeEJ5b0OPx4l0BY1t5KRQDMXiKfW6jHNQ/+c0PW
	 sLAfOJ6oxfJKivSwMA4bTQ5zcC+Dn+qOy4q2siRm6X3ukHKA03/hZTuniFMx2AqGpcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=bdm8RvKmxKqq1er3xcm4JkN+ycthnW7xGvcq7rNQA2Y=;
	b=jBuTvzUFnMXapVtwbrc5QsYYo3eNBklaRj1q8vHhJaIL1IGPqvj1tF2HZaqZ+0fHTu5D
	 hODV+RGrMWhvX0gduQZ8h8sIpsBsKdA7CAY5GqutLyIBAW/1OlbW0o0ByTLmM2kEak5Ir
	 AWo+tBlFI3EKc77B7jWzfhacvOOKx6voHhFLyLdZfPRwfHznFQkW99TrsSfxBKjO2lpYk
	 e/JfTr4Fr/fX0RYvlXDiAuL08nTSpYJ1HMwJaspc7JFs1wXQIzcVujva/H5osDEYbP4OQ
	 +fcf3hp5bKrtdr8LLzxOhJ7Mc1fVv3ITzJ6JlokNSu5N6feMRuovoxXh0cMbMhFXhKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aPL9wQYX;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A9A4606A32F
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 15:46:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A9A4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aPL9wQYX
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c8208ceb8dso2930771a12.1
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 07:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797608813; x=1798213613; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bdm8RvKmxKqq1er3xcm4JkN+ycthnW7xGvcq7rNQA2Y=;
        b=aPL9wQYXzHiXyS47SEug3DYL5bcRxggpTdDq6TqT1syGy4MhfPAII1haVxL0+4IXet
         i8i5/y8vlg7G+j3H3Vx7aQGJjXGq0ofmA7REW+D3N0QNjjN/bQC0uqBabBGEDZyYnwsI
         P1jm4LBb6Fa8SvVE0dg5P9Z4wZqzs0Q/xTkOdy9zSwag590h7JW/Iz6RHSGsaV/+awAC
         NKnj5jMUDXEFu2HYqYtXH4kPdcboHHQsHJqDs+eiwJFPqTgVjfhN4W8xrVwI3ZlIYpQk
         zDO/QhvXV32DYRbe5iyhPA+eEiu5mejIhe2rutkjaQ71kJiPvEoXvPkulYESqniC0yvr
         7gaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608813; x=1798213613;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bdm8RvKmxKqq1er3xcm4JkN+ycthnW7xGvcq7rNQA2Y=;
        b=ULL7+PrffCoeAzsBvFubadf+oeVIfFxlQsm6dkCnn3m2HbBaBEv3wMZbtAS6b97odw
         McfctoxPnkWiManHCILajSIyqzLdX4fkk4S8II/QgdS93YHvvhcnCUKIz5+Yt6DCEZHC
         e3+v7mPTTS6omijE5lwklmrXjQT5OYQwAT4E82RoeO+1XtEuV5USsRx55fsLgxsnDmaz
         DPQwRWUWNQbZkeFLbzJRDQWkAeHAP7Q20eaICMABKnsMqnBixC4Qe/Zzw8I3rkFNWnH1
         jy0PQzF2eOgyJODNX7C6XINDXM60R7YjL5CkUpjIOXuWFIQOofhEtNNccBnLeJIf9yB2
         BT2Q==
X-Forwarded-Encrypted: i=1; AL+hErHnKN/j9DOF7fzrsHRBnKO3RCTgmpRx9spitrRVTBxhW/woQzY+BNwmrpLlV2tImUO7A34Bka6nAvGxw/2P9rhHNQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG39/WNCdrV/O6KrPGKHnYwK0kfiG41y5BMA02ihD1BlT0NY4t5
	lI/tcDUS0YSmlBZcZYrW9iB54fcYFYxNOYXow7cwSI2VfXZ/X6MPbJNTciiecyG78nY=
X-Gm-Gg: AZFdTZcREQPngZZqWGujYxQyPKq3ITpBl3F3a2cUMwQeEfRj5OQkyUdAcZY87aUQfcj
	jrzVew4g0v0xTVoKvpkpGZCOxt82fC7FpFKs86pUskyr6yRvqN0Nvr3UVGdd3A1KbUWPmy4c9Wq
	YWL/ivlxzDDy9zWhVRGGDhXtGo44ZA1/rbiiDvSIRC8jqabb2qdjzvlBjNQTzytfJhh9VCx/4Fz
	O8QR8PXBUM49xqFysYap1e+3G6shUh0fQL5c/9MNEEMhm8v5oX/QzRv+FZkGluIcfx1tqJIurkW
	ouZaP2PmV6eTkmxgNu07m6Z+WPc3ZzZ5K1Dbv/jPj9TmHE91H0NjUfXWkG47CYsXeW25dUyE58x
	YGQpmDKJcGJnV7jOiRIArk3SGUByvgE/cR7NkjI//WBB3KRie3xcdGgO37U8BbT3B2ttUP9kZL3
	l+03/RNwspPkj9PrWX98Esry90Kpo2UutHYYkO6v26XJjoz4yBq2UgnjmX+rH1ozDUgynI/Z37C
	/bKjGFSb0WYq0l6bNLlXt5qUkGlOC9l/SfKQox9+vyQoIZQXwX7DekWpWBNxGHhA2UZBDCnFyfZ
	9pfZt8wpaZ9Q3XeMVeljyaargJWk/sioPonnWmELpT3e3ft0BrgK6U/aIgy9RlGEtgmQeAj+cSb
	o9P7uvrSPcdQ2ofpDGpivlpAko0LHn1ED96oWNM0=
X-Received: by 2002:a05:6402:c50a:20b0:6c2:a9a0:a69d with SMTP id 4fb4d7f45d1cf-6ccaf58f7e4mr1342657a12.19.1797608812822;
        Fri, 18 Dec 2026 07:46:52 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb4a3a7e36sm1812766a12.8.2026.12.18.07.46.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:46:51 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 15:46:45 +0000
Subject: [PATCH] MAINTAINERS: add google-soc mailing list
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-google-soc-list-v1-1-1f8ecc79dc45@linaro.org>
X-B4-Tracking: v=1; b=H4sIAGRVJWsC/yXMQQqDMBBA0avIrDtgQivGq0gXaTLGETGSiSKId
 29sl2/x/wlCiUmgq05ItLNwXArUowI32iUQsi8GXetGadViiDHMhBIdziwZvTcva7Sxz3qAUq2
 JBj5+x/79t2yfiVy+N3BdX0+gZd5zAAAA
X-Change-ID: 20261218-google-soc-list-dd95a929a40f
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Brian Norris <briannorris@chromium.org>, 
 Douglas Anderson <dianders@chromium.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, google-soc@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

A dedicated mailing list for Google Tensor SoC development is now
available at google-soc@lists.linux.dev, archived at
https://lore.kernel.org/google-soc.

Add google-soc@lists.linux.dev to the GOOGLE TENSOR SoC SUPPORT entry
alongside the existing lists.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 MAINTAINERS | 1 +
 1 file changed, 1 insertion(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 08f70fe7acaa..409e4e1b0fe7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11595,6 +11595,7 @@ GOOGLE TENSOR SoC SUPPORT
 M:	Peter Griffin <peter.griffin@linaro.org>
 R:	André Draszik <andre.draszik@linaro.org>
 R:	Tudor Ambarus <tudor.ambarus@linaro.org>
+L:	google-soc@lists.linux.dev
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
 L:	linux-samsung-soc@vger.kernel.org
 S:	Maintained

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-google-soc-list-dd95a929a40f

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

