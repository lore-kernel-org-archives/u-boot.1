Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC79606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 19:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=B/J/jfws;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=WQV+U0OJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 22D2A40396;
	Tue, 29 Dec 2026 19:54:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1_ogZwMWKRQl; Tue, 29 Dec 2026 19:54:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 79AF04035C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798574070;
	b=Tj/w5ikAR5Fn5LPdv9HZhxQZVE1ETszyfXVaVWVsHYFwiK759pdYf1Zm6t0v4IKyt4ca
	 UioufNa+adSSGDtpqV/jF6nC318RNu6PA371KV2gwUZildkbVos833GGBAyUaXeeJioE5
	 N4JMCCJiNMkxoU01XtZotBXekQCeOUVTOPs2wUfIH80jp7LGu6uV6ZleNCEisMux8bi55
	 I8zg2Wdljwtl/3klYjipmngDsC9MkB6DSLi8MrIdlRvj37T2iE3hE01rgz4l/0jBVISUV
	 ExlgsA6myVgKTUOo9j5ywt40JdluENCoksRb8tiCPLIs1zZtt9HYAhFbGp0XbgQoDNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798574070;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=cvXK4tIKlx5P0xkJaC+FCgNXtKhE6KuCX1q3NedBdwI=;
	b=aU+eVPleeGsuN9tEJoHGcwD6FTAyCLLzfAzQQFC/NYVecIvxGLcKaS519iTCrCMr1Qxt
	 0EeyHUVe7Z+blaD8ogr85oOWM7BewKva34lqAGICPk3qY45H1RkF/rBBdOm/MnRh18pl/
	 ToQdCCHrPytg7aNUyOM5WDQ3FlJyfZ6XbdwulVOzqsXSiWsPOcSIoV7HsXw2SojdY4AvS
	 EL80z8Sx0J8AsHTRIIg9+wkDhu3e/Rt6zJ6j51aqzOnktub9zl0wN7kRXY/pq3vSmXKvU
	 i5vj+g2qGcAoHtLRbNT0RR32fXYW3B6f2U9ss19MBTTsSHOKe/T73rhHTKiGlBZPtyw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=WQV+U0OJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798574070;
	bh=cvXK4tIKlx5P0xkJaC+FCgNXtKhE6KuCX1q3NedBdwI=;
	h=From:To:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=B/J/jfws7xKcVNGch91E4AlJnEkc8CqZ15ge47yzKB3RghPDIQr4hPgksIY4wC83t
	 JUkolpZHHyhSzQ5PcvPHkWxOkYIONYZNEttOCDzVW5DCrY+TvvtL3TqP4zlkiiFlsb
	 CbivhqE7d1RCjDCoJ02pMa5xWEeuTXjkhlTYpM/cuvzx9OMP/dmFl6ql/wx/p9Hf0N
	 DJThKmzE0qW9FGwoD1nAWgYcaiwwybHR52h10TQZLd8f87nzYl/IHGzP2KcBVv96Yc
	 W8lN/FUnEplC7YiWXyLJOXulEVPPTaENnZmGi3oaba85bA8OCjER21isB6rpU8+Cou
	 Tdqs1EJEUSp6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 79AF04035C;
	Tue, 29 Dec 2026 19:54:30 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7FDCDA0F
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:54:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6566340396
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:54:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h1c4OFr5lC6S for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 19:54:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9E32C4035C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2c; helo=mail-oo1-xc2c.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=WQV+U0OJ
Received: from mail-oo1-xc2c.google.com (mail-oo1-xc2c.google.com
 [IPv6:2607:f8b0:4864:20::c2c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9E32C4035C
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 19:54:28 +0000 (UTC)
Received: by mail-oo1-xc2c.google.com with SMTP id
 006d021491bc7-6b1afdf5196so2481545eaf.2
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 11:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798574067; x=1799178867;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=cvXK4tIKlx5P0xkJaC+FCgNXtKhE6KuCX1q3NedBdwI=;
 b=WQV+U0OJe0pbmiECe6S9LzMXkzjqFEY1ffAv1s4/Ke8ATJ5qGm1ynO0tF3Z0nqHbYl
 WasERgZcuYJvqnjYpcyB75Zlt94jgepbJ01X/17Eo8m0xwvwr93hqWwftLYBEue+JKV+
 KTnNjIdwNsqmNlCiqdwpgAWoyX3ECkTqaAIwY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798574067; x=1799178867;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=cvXK4tIKlx5P0xkJaC+FCgNXtKhE6KuCX1q3NedBdwI=;
 b=wLI8V3vCeNSZuOyQ7mav2WPoQJjE8qZDfAa11vu6lfP9h0dn+SCSnrYbW/lWQS1b7F
 /hGdoYWHQ7Fg8dx9CB7LHrj4ehVNgAKwj3hryITI7GmYohoMEoaNZ2h2imAWM3G2+K8r
 JUbCkh9fPCaCfHnsLJJ2XMtyD6Iti2esU9FW8amep1sfwaALBA3OffL3SsrFq2lxJ5kp
 n+lMCbUCrZLaICboOP9aNhgPqYQn4a2M741I2TKIB/AOoovtuCE0wqmJrvtwsupwqyF3
 itoNX1kqJgEddsMpVm0ONhxE5ZdGUW7Ud7gf0v4+UM6L1Iv1qhLmZ642N434JUTDTdaC
 Maiw==
X-Gm-Message-State: AB4q+uFUV+0xiKGckJFJKXAwcKj3Dxh7bkvYkqKyhGxUvkm1zfavfqyX
 SV5dfnQ8FjyB653jZozLTk/TCVGZd6r8cVDW6ApYnkU5pVjSbDpv38PiY44qjshwayIT7Uwibd/
 8wxRAM+Mepg==
X-Gm-Gg: AZFdTZc5uk9lp4vQc08vYjMQhdRwpo8Eq1Ozt5xKniZZDeHNg7NxDKRdHmoqzTwWafo
 LeA+jdzGgH5TkhBvH4esbQBVZvc+3R7igeD8U78Rqu4LcaMhIrR2SYgxX9tJgLyYCjgJtOoas78
 FobGrgy7avndDvX3BLkQvh9H9rudJalN0tyUpIQXgU+laQUFvU5+0/fAYgtbCnLpYddiA7dJQfG
 pRJgeQLwDeezKnTdDAzcyFWZSCh0OoMHE36GWnQZ20BdR3shHcz7FIvXuMgCwagn/wEtlGP8JYX
 wkgaZNxpu73KT7K81+JitL7xDKFDJsZWO1YET5iRe1NEV9GMASkjT7jzBv10qiDi87jczq89fAC
 ThS6fPNDYiStYHF8kVRg71vp4HdrBa8hgnnD/TD9TebkScsSWqa3CRUXDwSEUWkIFnmHFvbSNno
 JYzMV2ZuP71XaFV3PoHcriyxkRJ8AUzNQRvGE5BPrb3pwtaXiYG3w+vVYFXcvM+GCJW+RMOGeFw
 q6rDDJlfvlTu9hOTEJ7dkoixfrnZqQ8zi97NJg/HnQmOJgytQ9nstE0gUswH0ulrRSFzADcd12m
 lZDfAWImsvdxiBrBibsa8cJN57zvhzHS5wcxD8J2Hm/9At4lXQdZJBZSzDQMxf3hLlStAPiwhDG
 nSF+WtFS06IXpkqZvUAmb2lDOPdXme/ZMAq7zaHd3v9Zen8XiKGZQEFrQCUoUNBnLt8mYYSGEm2
 J0F9JKSY/v42VXjvlQdsFvhG3e9ct4Rk2MkiQdkqtUnQYyS7juYexTfM3Ju1nRvqIPzeh+ylfOK
 Oxb
X-Received: by 2002:a05:6820:55da:10b0:71e:270:f474 with SMTP id
 006d021491bc7-73ac826573amr13633936eaf.78.1798574067411; 
 Tue, 29 Dec 2026 11:54:27 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-521d45e3e31sm15730090fac.16.2026.12.29.11.54.26
 for <u-boot@lists.u-boot-project.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 11:54:27 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org
Subject: [PATCH 0/4] Enable building containers in CI
Date: Tue, 29 Dec 2026 13:49:22 -0600
Message-ID: <20261229195424.4023286-1-trini@konsulko.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hey all,

A long-running challenge for dealing with certain classes of bugs is
that to rebuild the CI containers, you need access to relatively fast
amd64 and arm64 machines as otherwise the development cycle is painful.
Recently OSU OSL has been doing some work behind the scenes to enable
Gitlab to be able to build containers in CI. This series takes advantage
of that work and adds an optional pipeline to our CI to do just that. A
Personal Access Token with a docker registry is required to publish the
images. Most of the changes here are not about doing the build itself
but rather making the current build quiet enough that we don't exceed
the Gitlab job log size limit and be unable to debug any build failures.

I hope this also makes it easier for people to help clean up our
Dockerfile design as I know there's things which could be improved but
the barrier to entry before was high.

-- 
Tom

