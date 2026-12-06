Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DD0606A31F
	for <u-boot@archiver.kernel.org>; Sun,  6 Dec 2026 05:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=KyAReSk/;
	dkim=pass (2048-bit key, unprotected) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=uSSZmUiy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 258E18108D;
	Sun,  6 Dec 2026 05:20:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b2_gYGLUsP9U; Sun,  6 Dec 2026 05:20:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 79CBA80D63
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796534410;
	b=YtDFO2ZU8uN21HJ0PkTsy5BE+/IKOF1rvcW2oXOyHMds+FFrlFFadnZ1ZtBKZy/Fg56h
	 0x8MVBgSNKQ3uBindNed6WEwtbdzKJMzsQrLAmVm6tRbFI7xlh26xVBJx2IKq2Uqhm96o
	 OA13uK5bOe+epUKVWIVz++TKcBQxFJbfMU5/K5HNmm3SnhgX3y2uSg5jlCu7dZIbDrDD9
	 5ldG94y2o2N1Q06jVzg2kEQTqV58fRqOw524u8derRiPdPciJ83rLaEwZDVNQPsp0HzoR
	 4J3Nycuki7rC0Tn6PjIYoH9oiHNPFqscUrDRKYPsrqjgPqeqfAVbga6EDhXrMQWOHJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796534410;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=LaV73nffdlNjl9TtT8zwz9/QbVPzxuR0DBB3aM3w0/w=;
	b=BuxRsaI0F6xJK8YqI6YT2Kb9bGE6hEqcv65RnQ7h0vBeLdwIY9m/NQprlDIZytbLwq4j
	 UaPV7CBXr+00bRccs9BL8905K1dg2+pr+O6sqkudxSLJOqcFQd5ibHGXX5PlUJgNgQtPR
	 e3Exan7R2ikMO/87qQe3QG5jUoH9OZW5Q9lK57nCy9XaxbvaIgL4trSbiHmTwBk1o0vFt
	 YFp/I3WRQfNZJvlVpEDh+kq9CGw3VweIDaonRsGEob21dM0SCR0L9o1WSf5mXG/jeBrhP
	 1w9gDMqBFFMLAZXAY5Xohfaq0vycoRN2FWJxCybuN1AUNN25j8Bzv6Efv+DkOSmECOw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=mechasystems.com;
	dkim=pass header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=uSSZmUiy;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796534410;
	bh=LaV73nffdlNjl9TtT8zwz9/QbVPzxuR0DBB3aM3w0/w=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KyAReSk/9U8M0wHvlLfw786qMXTvsJ2Q01cKcZSy874fxo2UsxdEAkfi2Dg/M+s9m
	 qpzTDqXdZM9hMGaMb1ZlSvB8oNqYT9ZyxPzSiYIsdwswKY1IRRa3M12t4jhZZYIsb9
	 GYVr2XXZxC6mfVHFwRDeVvaTbRH7cqfvhCyGYOX7vHhdz7GefHvc/vw+qWcKFTUS3d
	 DVeHDX25gFLk5IjYpohPhcY5q6dCQ0GS06byYVVpRnxmAOibgqlPZ8ZItgEleogufS
	 jF12DsaPR+Pb1TYomXPJx5B6X/+meH4HaCXDnCCxV8WPDacfA+6MuKoIxLeOA4s3zH
	 O5d+yY+wIjjXg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 79CBA80D63;
	Sun,  6 Dec 2026 05:20:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1D4A376B
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 05:20:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0E9148101D
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 05:20:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v67kHCnK-u0i for <u-boot@lists.u-boot-project.org>;
 Sun,  6 Dec 2026 05:20:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3E9E980D63
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::1230"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1230; helo=mail-dl1-x1230.google.com;
 envelope-from=advaitd@mechasystems.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=mechasystems.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mechasystems.com header.i=@mechasystems.com
 header.a=rsa-sha256 header.s=google header.b=uSSZmUiy
Received: from mail-dl1-x1230.google.com (mail-dl1-x1230.google.com
 [IPv6:2607:f8b0:4864:20::1230])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3E9E980D63
 for <u-boot@lists.u-boot-project.org>; Sun,  6 Dec 2026 05:20:07 +0000 (UTC)
Received: by mail-dl1-x1230.google.com with SMTP id
 a92af1059eb24-1b59dfe466bso2995591c88.1
 for <u-boot@lists.u-boot-project.org>; Sat, 05 Dec 2026 21:20:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mechasystems.com; s=google; t=1796534407; x=1797139207;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=LaV73nffdlNjl9TtT8zwz9/QbVPzxuR0DBB3aM3w0/w=;
 b=uSSZmUiyV+IFWMJo2maG6SO9YPJUJLDdSoDsXuESMK4psyj/WXVvq3VfsoT4CZXeWD
 zL2QjaQBxN+cOhoYwhTEiIxdfcDfRNT5KCma/gudtOZdIC6nFQJIHIfhCeov0cyeSshw
 a6fSsNXfS+iz5rD+ioPbMA0KWXCzadNQALIaG067xqKdUpD9V7eV72klYdS1ESOcl7tG
 Qt9PdoUes/nRekqz07yHUFQ2khicjgT2UjzYGxzx+45LXmdaLlFKHTozLjgRACrfdA5U
 jJkTRPjnyDgVCTTbbQf1fFYJZQDNAE1vz/f2CzZsd+CybTw+jZYATZ4HsG3GY614yJHY
 4iJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796534407; x=1797139207;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=LaV73nffdlNjl9TtT8zwz9/QbVPzxuR0DBB3aM3w0/w=;
 b=xFqug4smsqpt43T+raaJuhk/X9iRAaVd4U43hBPv9s++Id6v3pI5nBafBPzIPzhzXm
 RnGc+Yt3xC8AgTJgZUSH+5N0+3gbS15FPlPSvAZKa6fr8ylh+F6hg2eDSfPo4GUs7iAD
 gjK77ciW+3NY1W3hggb5F16ixSi9SaBhL65Uh1nqKWYzrfVQGQTtSHWxk3zh8+3QjC5I
 vVhUPMpN0g/WDhSrr80quhS9OGlLbwXrKO6IRCJACm6FbZI+VB7636yKVIA2/KT/1kzN
 KLV/o97tmFx17W1WK0VVfIrGWNj3JnzKlnCnhug2La8v393zYHalWAy+iRotjwRUTDyY
 tzHg==
X-Forwarded-Encrypted: i=1;
 AL+hErFktSYJoPAac7wIJGQxElPq1rdooyxTYuy9qNQJogxd6vjq4nkTPAyWC8Rft7+BrQHPEkx+uH0=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z/DQj9JVVh6v+l/nUP+sfQR1fKrSBRsBDeKmsCUzK/aEHRngMUq
 GViMqATAnIEvwiJ6X//EzudVm64mLiLqq0LkLxR0/DGuCNF89cYPwVxTBSQCPvsqk+oHTwaA0Xw
 SJP5oBGjKWTZzVCFGhQ4NE122amWd/57tjJQ3mXrfrA==
X-Gm-Gg: AZFdTZfNjHj1Kmo5t3u92P6d5/VSBf9gNewjkGvi+CSUQqsJEEqKC0Lkt5psL95Rx1B
 U3IgkTtbUiBtnVy6HNx5oRP0EJx6NzNiYQo5X3NrdxoZ/7TCRjOEaXawMA5mJ+iOrIUtMiCI2bI
 9JKyoOC8Tvvkn9HrURwu+kYxmHrAxGhOL5wnVaO3DyiUYD+6kAZ4d/a3dwvTltnancBnhe8b0i2
 tWoGaVipa/i2vtTXsmZ2H9w9ZtNPN0KHujQ+9NgxDdo4izfZoJmTWL5ZxUjK3rl9DsK/TQWRwNQ
 TOwg1WT6CN6ZjCWUBgKFf5lWpDzOssNpbSWCCQ1+OHmEfQbbMWQPI0fHYSKHNQq6hfpSULIs8t+
 /aa75oJkbhdKbJEqq8WpjSrvKlt1H9LeyIbo=
X-Received: by 2002:a05:701a:ccca:20b0:1b2:373c:997 with SMTP id
 a92af1059eb24-1b5d7104e9cmr6336349c88.25.1796534406882; Sat, 05 Dec 2026
 21:20:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204151537.333228-1-advaitd@mechasystems.com>
 <20261204190844.GA330505@francesco-nb>
In-Reply-To: <20261204190844.GA330505@francesco-nb>
From: Advait Dhamorikar <advaitd@mechasystems.com>
Date: Sun, 6 Dec 2026 10:49:55 +0530
X-Gm-Features: Aa3M54o3Ixhho63oz4bf9vfTKLvrurBpevZnVd-rccDSBcG_2dr8L5Xz5Fb15GI
Message-ID: <CAAPs2HRQvyXHgs1_GdkHHkA+_ecEqk2aNC50QQ7HjLBD7gqJjw@mail.gmail.com>
Subject: Re: [PATCH] usb: dwc3-generic: support i.MX flattened DT
To: Francesco Dolcini <francesco@dolcini.it>
Cc: Marek Vasut <marek.vasut+usb@mailbox.org>, u-boot@lists.u-boot-project.org,
 Stefan Eichenberger <stefan.eichenberger@toradex.com>,
 Xu Yang <xu.yang_2@nxp.com>, 
 Fabio Estevam <festevam@gmail.com>, Stefano Babic <sbabic@nabladev.com>, 
 "NXP i . MX U-Boot Team" <uboot-imx@nxp.com>
Content-Type: text/plain; charset="UTF-8"
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Not anymore

I thought it was on hiatus, didn't know it was dropped altogether.
The i.MX95 is supported though, I'll submit a v2 corresponding to just
it then.

Best regards,
Advait
