Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6C1606A31D
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 19:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=A2Sx4WRk;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=RJw1KW0w
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7AF7560B44;
	Thu, 10 Dec 2026 19:52:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PBfx8RlgvUQ0; Thu, 10 Dec 2026 19:52:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CB48360B20
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796932355;
	b=HrfMwffWPzy0NIHhXwfxhuSkWm+J1CIWhqXFyDc+BhsOBGVTDGBcKZUGz9DP62s99u0J
	 DomTcOwagZO1+IltP0sNkBqRJKXDqk1rV0qQoQVOHrtfxaWuGQF05k3jPXuBDyh6PiF3a
	 +ql8aZUTb6AtJyTR67Db6mbpQgInhpkqE0YPaZ0n76VZz8XKdknTNkzw8rYCcusrrIHeY
	 NQ0ni7lkOLSCGqxEY758seMQwXV7XRNvlmp4Kh80+gNNXAaEAR8VKND4YdmnkAKZMghCp
	 FXRfcHHMm7JE5ddtEd1keSp5K6+Cr4Un5jPW6kmxStWYgjC8CQL98TedPuUg9jFFqJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796932355;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=Kh9ovJC0V2ZDJdTArJrYg99VQCya3Ol3eGSpPPsYMj4=;
	b=Vo0yRF+xuCNGyKm8QDKxuEX7KDSeUS13LgFBWH2smKP5SO6oaVKk/5mA3XOqoPTKzxBW
	 ADJhq/7siUYv35UdnP4GKpBMFGNGAlsgFTk4a5Lwzl0VV/Z676GpkTASr6wX0hvLkDx5l
	 0wYl0KKnXNGfBEmAY/9MqeXI5Avhom2vndgcB/5mEyrwtLq7ekDBb/aoniH4w9J3CvkJ+
	 x8hRrm/u9vGVI7eILrPANXTbLj90jfozA8nzeW3P3ahzJL0YhMIrORC9pZ6+epGAASa6u
	 W7C1ocHwExZukPxRKwD/IYpOJsbxJl7tYOXvhwsC+lEeGiusZydtJt0qAT8lmR1eDCg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=RJw1KW0w;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796932354;
	bh=Kh9ovJC0V2ZDJdTArJrYg99VQCya3Ol3eGSpPPsYMj4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=A2Sx4WRkFLBvGatO9MTjNX73eXUwbJBNz1dwVISDe0xsgrq+u4h+vaKjZdXSXFImg
	 7vXMOJGR3WMFBos+dIp18BdkLZtOA+WgDK0zHUpI6Es2gBqg+IqgS9/6KZfeYY3j52
	 z7eJ9UsypgvjwCaajB1UHI/R7/hVO6U9lyWGJyi+XYHlt52RKesKLZp4cjMp9wybfj
	 M+AFnmx/sB2OxZwLcyvJyW66w+3PahfsVoX9j21d1fd/csAdvp0hMwuH/6wY3eM2iW
	 W4bbkVI/HGlyMvMYmfLwvABIJahOoyFbq5sI1+PtpdD7Ui96715astZPhkQj028Iad
	 lkKfGrl/UJePA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CB48360B20;
	Thu, 10 Dec 2026 19:52:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 56B10426
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 19:52:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5481B60B20
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 19:52:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rP-sYMmKo150 for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 19:52:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9B62E60821
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2c; helo=mail-oa1-x2c.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=RJw1KW0w
Received: from mail-oa1-x2c.google.com (mail-oa1-x2c.google.com
 [IPv6:2001:4860:4864:20::2c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9B62E60821
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 19:52:32 +0000 (UTC)
Received: by mail-oa1-x2c.google.com with SMTP id
 586e51a60fabf-4cde21f3efcso18633fac.3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 11:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796932351; x=1797537151;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Kh9ovJC0V2ZDJdTArJrYg99VQCya3Ol3eGSpPPsYMj4=;
 b=RJw1KW0w2PVCASob/W/rE2cE8eIP5bSLvS8v1MVGsxt0/nQ1EUJUnubYzdnRJo3W+Q
 Nie3N4DRdEcmQnDE5CsxZBcxxLtqV1ldKoJKGabvWX/IxnbdrISbQHlEPW2mmtUiJfKD
 extRp9V3F5tCsUsVqD5LgzRvMdLamwEUv7x9c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796932351; x=1797537151;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Kh9ovJC0V2ZDJdTArJrYg99VQCya3Ol3eGSpPPsYMj4=;
 b=QPUxWNuka36/oIAaU1zNCXpIsa4aLpF6PBzlTGQNR8NS7v0wV0RvUIMxsVQxIjy0CW
 YibS+MjE6AuH8z1WouqHusv1FSrZ9BfdgV5K86jCHIEcvU+4KRyNwRBbtRFyf6nCXf3s
 8pEfLyc6U5oERbTl3YsmOj/S7qaC9f0wh15A/8uPbZU9Ry+1gWxfY7JCbo0+HDX2SifQ
 eM23Jn/df37AjrbG2YL+M9JmLO9peFjdXjdYbWL0nraDlYNBf0pdzQph0h6VlrMh2Ln3
 Y2swBYInKFByNGGb0PzuP/drE9kYYwzNM1vpZI/d/MBEjpQ1YzohkSatJhaN5vOg8IBB
 EVYg==
X-Gm-Message-State: AB4q+uFyP9/FdiWbQp3rcoRE0EPCudRoZFZckM/E5sWkG3CVkHEAVL4D
 8HkX1AHrCJpGj+XJQ3hP/vJk6E/BEnDnJU5araYVbuGdgOy0cmPFZ2oZUc9ZHuI+9Oqh8FN+Iv8
 uYCIjvdE7XRr8
X-Gm-Gg: AZFdTZeMBw5uuBQUl3EpH0aw/gRbtROxEm0fIs9fo9Ctzyw/2zqsjyDONKfOE+qTEtZ
 vg1uLJ6buUWKllZza0f16oIKfi2BPgV116AuTvckyFSqc1xVqagqHFhtewVixmOE72K0QlvViCM
 KGgWJbfGQ9Yl1/betX0y26c01sa6V41KNw03t6NinWB8W27hFx5xqweul40418MzFwaNyMmnKpy
 W0eOLSKAJWz0BDrqLmorRX+t9MNUK/dMgxZhm/9ATQOSz/260U5u44/2fQzkuag9shdTRtwKPrR
 kxRPYoZJcZHpKn/rj2OitCKTVOvPesZ/zTo9DL9dfIel0WE8JVceCvQD6cR4RW8iIHumWjafeXM
 a22uYG7cA+Rt3BPD6Ws8Gt1KypW0abK6gREBV31VjoQ5bQYuLgB2lSfO2XrYg/YsLss7log7VXJ
 zFYiA+AILSDJNzeoR8slnQ1+6ojACWB3zmV+rnnDQT+I0AV9ejlHiCM+td6hiHdv6AiQ5dMb8pS
 CrCcoz65NJdhVsm1QbcqAuzrPcXbSuTW/2fBRGJfzvyO6jsyek+eZvisK15H4hiEeHdFMf+wd1Z
 UkBQiopeSPHc0vM/WHZMrSXQS19i+ElTuJ34D5R7kMavooFbh+XOL1cXwgSshnfmsstv6tWQZO8
 0tnbd3nAJMmBroEhhQehmlD/Vfg9FPfCxGn6uTQr0Q6GmWJHSKJzb16rhsxBoyTXXzrhROwW3AC
 R79FAC3K4aBRlK89vy+BKH/HYUF/qvWa9IxWbGb7NwhSONM/T0TpQ=
X-Received: by 2002:a05:6870:b0cd:b0:494:b8f4:9a22 with SMTP id
 586e51a60fabf-4fac357ac7bmr179684fac.28.1796932351491; 
 Thu, 10 Dec 2026 11:52:31 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4fad8d21b4csm26188fac.1.2026.12.10.11.52.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 11:52:30 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, u-boot@ew.tq-group.com, 
 Max Merchel <Max.Merchel@ew.tq-group.com>
Cc: Paul Gerber <Paul.Gerber@tq-group.com>, 
 Markus Niebel <Markus.Niebel@ew.tq-group.com>, 
 Max Merchel <max.merchel@ew.tq-group.com>, 
 Alexander Feilke <alexander.feilke@ew.tq-group.com>
In-Reply-To: <20261210-tqma6-uuu-v2-0-611aaa9820cc@ew.tq-group.com>
References: <20261210-tqma6-uuu-v2-0-611aaa9820cc@ew.tq-group.com>
Subject: Re: [PATCH v2 0/3] tqma6: add uuu config
Message-Id: <179693235036.3029975.14833525914861035250.b4-ty@konsulko.com>
Date: Thu, 10 Dec 2026 13:52:30 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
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

On Thu, 10 Dec 2026 13:57:46 +0100, Max Merchel wrote:

> This series adds UUU support and convert the old README to RST format
> 
> 

Applied to u-boot/next, thanks!

[1/3] boards: tqma6_mba6: Check environment configuration before returning values
      commit: 6b818aea3b5f53014d45c1c352396f3be253c3fd
[2/3] configs: tqma6: Add defconfigs for UUU images
      commit: d45289c3ef38f8af21685d21413f7423c213f4c9
[3/3] doc: board: Add TQMa6 README
      commit: 88cf10824a536673d2ab004dd4f9dda31d624405
-- 
Tom


