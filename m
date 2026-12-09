Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809612;
	b=hgEgWlmVpRdibi21abk+g6VZKSgDtC1nCe2wJhIwMtKe5mJKi+MfaGGiV1hQ1Gg1Ayhq
	 owFLhl8WbWgVxaI3O+CdX5Krmm2btrF1J/YqPywHxSrUxOi3CMm6h6ZwrlCp/Rv9Ex8az
	 BVxoe4mSvWoA5xDsH7BpQ0stRqg2agRWh0SSJc9XsjBwK3kJeLxUlgqqwTDHvwTBPTyaN
	 LzIOaINrLTM07LlazOF5Le4uFfSIyFFvtUjd84EUzY1jKBM75U4/d5eqihur9PdwUKXJh
	 b2Q/egkMfG04od0jB3ZVe7oi3lHB35LIdD5EPCopcwcbl3ubE59V6ePuZB/PHIK3kfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809612;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=MCpY95wnJiZIy5zKdFTmW3Mie+Eh7pmXuYkaPBT0t4Y=;
	b=rqsHbs6Ug3BEUMNdGYQtDxfLye0Hwtt+BOyMdthJblHtUvWGUXUSciiBb/71gIjgZEKt
	 dVSThOCrZCmwu7TKyzkffSDhW5iJwSfdtNWGBVpjF4LoqcL2GYMQBxgX2G4c02wYXBiUa
	 q4q1y63lAkF3F5WB748sxzNJyBS8U1Ka7XXOWp4vu9IueoCYChqZQdy/QSJUxtFjaLma4
	 D0AgLMFNrqdPCI4Buwyg1KQfaiNyjx1Ud3/o7vE7BryYH52aWC1aPNT9Aati+GzVF/0qw
	 5sBQck5l0lFn8N3qfsdFcTOAuaBaj9GIYrk4uufpCt/RmYp/CnZp3rek5HcuNAwMZRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=mWa8+59Z;
	arc=none smtp.remote-ip=54.240.8.61
Received: from a8-61.smtp-out.amazonses.com (a8-61.smtp-out.amazonses.com [54.240.8.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B48606A33F
	for <linux-samsung-soc@vger.kernel.org>; Wed,  9 Dec 2026 09:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B48606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=mWa8+59Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796809610;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=MCpY95wnJiZIy5zKdFTmW3Mie+Eh7pmXuYkaPBT0t4Y=;
	b=mWa8+59ZN3+UmvewbQ2oZnltM3wRSuQW3vZGnyeKsdSt+lEC+H4tn8j+yM04AZS2
	+Cn6MN7M7WpadI2jUhmYQAVzyzzMI+kDwLAEA3hcXOtsPTUsFkmX82kcx8g+71m258D
	SKmfv1/8ik1+3bqAuE83u9lgZ6zbOGCgCqx5Jhus=
From: Customer Billing <support@mslogicmx.net>
To: linux-samsung-soc@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8D=E2=80=8D?=
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a32d5d9-a51832e4-1f17-4a49-bf62-5fa85679a1e0-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:46:50 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.61

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8C=E2=80=8C
