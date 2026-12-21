Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797883742;
	b=uX9K4xR5F0bH3wCbTsMggA6aViuNJl+rjwweHiOSIMFRcRRZCAhmFWAi+6Z4/bWaL9z6
	 j+6Ni1uFxehUnOvYIAZmplkjsL1uly1TMgfzbsBQhBaMb9Dim0uJdwtOtuEKxdsNCfo1h
	 G9sTzqZ5zppcYEExeUoed+QGIhp6yg5k6055L75nedoKGcuD0pzjgqwmtcLgaFdKFiYyI
	 Y0jBu2YUgJQoJW+L17/NOFjBREKOykQrthLnlT70A9RD02tO9sQvTKbIGXpjuK4Jxq2PW
	 xiLf8fDRz+4ZubDD2GoMzvb5tzf2SJGu5DloG+uRJMzdILNHN7EJJMBz7M23FYImeIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883742;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cjBPF95Yn37CCmwtoxwQZFUQHH5uC6T6WT4QRwDrHxc=;
	b=blVx480A9OscV+lgObb7sPO+GBYwbgHxT30cXnf9iVsfA4wT70nZ+OmO4foJkd140ca8
	 yGlTNJdi9vFsngxQsRe4y30+o8kb1l7Go+bXIwtCu6dNZG7sHDQ8gzCgQAyBhYWjTysXp
	 yg9x7sb2Ityfh2ZNJCEj3lButDJ5w07+sr+TTdY4uFXA5tZAnAY5MzE40z8uGUFxFPoq+
	 zrytTrf+QuaivSBoeGm42eQgKEj6j6KijU3jKg5K+4yafqitW8Apiynmd85D+LBxFnH9z
	 u0RratXRH9tYjwFX/5ZznmNVummWZ+qaWJySNYaDH1JSemU1gAlVwmfRNVenkoP5Rjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0VRw4zF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC07606A333;
	Mon, 21 Dec 2026 20:09:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0VRw4zF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797883742;
	b=eHU5iDpvrF7B8L8Bmblrbka+BaDLCX1ORU9AlOhXftnWFw+R/l6u2vqRfu0kJ58UjEsA
	 mmpE74lGYLGFlA4myTB3E1ymOrihLPWvcqhBC1lWInJUNlzhMkStWuxo6Yy03Ly+yzEKr
	 XeZ+hwO9ag3FblROoMTmlWmFKThBcNmBI9cX4SBIvbgsfOKNtia9n6dN6+aQFxxcJpNoY
	 Hmi8+2JEvCILWfNPzGZERuPoz3v2fas5zWDeB9084JXSl4TOtGJm9PITRTBeSFmGQWStX
	 q6sYiu8MeEfBLxjwwp8OzwHXcpLLkq5Iq7+sV94oL6bW9RN37zGjw/4gAAgm48FTX5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797883742;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cjBPF95Yn37CCmwtoxwQZFUQHH5uC6T6WT4QRwDrHxc=;
	b=XKxVo3bfekhm882LNyr7m89OyOFgzy3Q8e9mXcqZ1JjOnLUGwDptS+DdCPoLYikWgDIg
	 ixM9RaMuxPlx/uar7Ba/YFU+rCVDqgkM52zzGeErXg6/ay6oExHceB1ahc0VterAqEcWD
	 BvV7euC5+i/9+FuH5ZYynVzO+vt76P9C9XEJesMcOt0ZsGGYwE9JTPp7xdpCZGGvz2x5A
	 X3P/+t+bRMRA8hnM4kkjOlWRZ5pTC6QHoE9qxWis+evse9tQVZiEI6eNBz9bZO4RkujJ7
	 fOsJikIuGGs0IBj2P5WF2YDQvH38JmJY+qLOobwX5jvTXVnVoCl9sAFIgZxKnT/dhTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5DD1E1F000DB;
	Mon, 21 Dec 2026 20:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883742;
	bh=cjBPF95Yn37CCmwtoxwQZFUQHH5uC6T6WT4QRwDrHxc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=D0VRw4zFKGBAlmW9S1RNI1LNHADlCUZeAYrxf7jK2AQBPsG6rv9z0f2SYeaZeQ8iX
	 hwtIV1xJ1t4DejOFJlXW0hmC/nWN4bEaj7vK+jzunso+jgjpqeJ3bbrgiaj5RyLi+8
	 GJ1SM1NXf3az5cxgLoThFhIUicOj9AzlI8v7qV7qqZQ9O4jo6QIzoNdZcv8c7PqrKF
	 GhUE5ajQZK2gCOe8ak2b6DUEA4RE5gR6+hWGxHywxu3THNdWP6/YgydT1uu6uIDnuc
	 wWpIPpw8yTsIk0PVgQQz9sYEPVSI2wSY+0luGVUFNaVMO3l52w9oEl6fZQIvXre6/7
	 9YMvpCV57Mr4A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DBEC45643F;
	Mon, 21 Dec 2026 20:09:00 +0000 (UTC)
From: Aiden Isik via B4 Relay <devnull+aidenisik.member.fsf.org@kernel.org>
Date: Mon, 21 Dec 2026 20:08:56 +0000
Subject: [PATCH v4 2/5] dt-bindings: soc: samsung: exynos-pmu: Add
 Exynos5515 compatible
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
Message-Id: <20261221-for-next-lucky7-v4-2-53db140646c2@member.fsf.org>
References: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
In-Reply-To: <20261221-for-next-lucky7-v4-0-53db140646c2@member.fsf.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Aiden Isik <aidenisik@member.fsf.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=956;
 i=aidenisik@member.fsf.org; h=from:subject:message-id;
 bh=qDx52dhyYXpWmX3QzIact3B2pURE3Nd/2a/O8xAr8GM=;
 b=owEBiQJ2/ZANAwAIAUknAbLEetfrAcsmYgBrKYdb69HCZfZPe0GP+TCFkMv6alJlBon08/v2q
 G55nm//aI2JAk8EAAEIADkWIQSDy8UkXGpc3JNbEaVJJwGyxHrX6wUCaymHWxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQSScBssR61+sO/RAAmqE9QhqrJ/M7teDJICoSKJf4js0cvy4
 HSeehBdUiQuf5pUxytHtAREkASn6AkBgCVISOZlTX85y+8hgZ4EitlrS8VlcZJwRJoE1fxH8p71
 P/4NYrz+KJ12HvqYETQtReD7Beodaxevb3YxpXjUvoj8JCZWTCyTpLbIubkraXOoCgflWiXrURt
 mjt98bttXwT8N1Z1O7dHgdTpAUZM9mqq6LWCahh2XLx+4kvIxGNDHDkHEOi9wJ4JIfbar8hmMVA
 NZQQKeR9uTHsMR78jFudXYBrOfWTjSdT3O83bfKhjiNrkjRGPf/GbUzTQEzJlRWlSgeeZxFBX0Y
 XvA2mJKagVdCLyj/oYwUUnK0jvjbLwU/y+2TuIpWQXeBN0TITTAlv4ID/zLyx7EHTW2CVYZv/b5
 2proVNDOGVMERTPNriV1nOgm6lUNqgKLEU51jjqyNRPUFZa3KEUaybBkcgBN+Xk81vXAyTd0hQG
 h+hPTBXlSsp1CgMKSEwvnIx5g4y8sPX71ZRET1kfXjFrvtwWNRhNTAIKkQCJ5X2WZMXv45mHy04
 ormLYhuZ6OthFM1ldOmn7iWZu5mk7tPdzo/BGLPLy/MOEEpB3YArGNenADlAnq/kRGiIlasIMLr
 CJq/8G8hCw5sWyTp5AYCjKrESqkPgZk3GGrVZNrWlYCAzk5it3ZY=
X-Developer-Key: i=aidenisik@member.fsf.org; a=openpgp;
 fpr=83CBC5245C6A5CDC935B11A5492701B2C47AD7EB
X-Endpoint-Received: by B4 Relay for aidenisik@member.fsf.org/default with
 auth_id=956
X-Original-From: Aiden Isik <aidenisik@member.fsf.org>
Reply-To: aidenisik@member.fsf.org
Content-Transfer-Encoding: 7bit

From: Aiden Isik <aidenisik@member.fsf.org>

Add exynos5515-pmu compatible to the device tree bindings documentation.
Use the samsung,exynos7-pmu compatible, as it works the same for Exynos7
and Exynos5515.

Signed-off-by: Aiden Isik <aidenisik@member.fsf.org>
---
 Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
index 5bd39876e3b3..1a0d9de79696 100644
--- a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
+++ b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
@@ -33,6 +33,7 @@ properties:
           - enum:
               - axis,artpec9-pmu
               - samsung,exynos2200-pmu
+              - samsung,exynos5515-pmu
               - samsung,exynos7870-pmu
               - samsung,exynos7885-pmu
               - samsung,exynos8890-pmu

-- 
2.55.0


