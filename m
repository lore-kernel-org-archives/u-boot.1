Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5098C606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kOMwFjLD;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=OCVwRfCK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2BCF6411EB;
	Fri, 18 Dec 2026 21:57:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wwn1CWE1PGI7; Fri, 18 Dec 2026 21:57:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 61087411C6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797631037;
	b=j2zOGZT/YoDpzGnSXmeJhExs6iEfo4dS8uIPmKqnU/eBTbv+7n9rD1LzX95WUxLrTKQB
	 LA/7bH8rlmc0KGJSsHVmlEWZmdRkffMI+vEZ/h4n3k928KhqPYv+QvCD7V20OqZBLVTze
	 ueBvXxQNAGI3nKyLflh6MlpW13+knfvLnnhEVX+SlknAF/9GmVEXt1rgdz8AXrz6c1GbL
	 a0dvMzYnKMj1DX4NOAO/NF7gEZXhoFC2ixWTAsDdOUdqPgu5+Z6Kzv6U8R9tmdiSZFwaa
	 LfBPbw4tCJ6qLudwlLVNbECmcpSc86xbYuxdSvhgJPV68XPvQy/Ng9kkus4mmEzrU8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797631037;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=5dpxps2byUfCUsHXx341yXTfBEyv/G9qBsYdVS3/wuE=;
	b=HwUyw0+nlPcSGbKjAskFEn+XZzmPNfO3QJqj0AUcdjlJ3taUS03ANCIYjUnlW61CajFV
	 5T2cLrI1Bg5F/v9K0UqEAZISaVi1P8PdbGf+HEfNkIy789ZWQFFWU50UIWpCkOvW5NHhJ
	 kVFNHAoASU5cebxsyAq2ti/GD9kdAaAuCPh5Ve6Bxt0PwOR7+gaipXZHEhj6/3DdKbI6S
	 unTjSgRmLhD7eSU6hd3DAGC5C33XSwxIsjQN86smRGo2G/KpvUfgM7biWN/IkH6oiBo4x
	 9e8lHIIidfvB0m/swoMO+YuWcGSOOSjvmCo8jc2RaovlsBDFW2Z06ZdyaQeDdKLoCVA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797631037;
	bh=5dpxps2byUfCUsHXx341yXTfBEyv/G9qBsYdVS3/wuE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kOMwFjLDlHqBuuSbrUFD9KgFCUf2tEdqosGuLdYkMqq6Kfq6H6KXlC2cGslTkjO4W
	 d4FET2lntUMSN0vCZrdP/6FHYZUrN0iY8cCwzIKOb14xK0RT3FtiCAcRTaRPILMXB2
	 KscBKA9JESkOqFbhIO2eVl1y2CDY1NVHYBxOb91I0p566ntNIvzyJPEg5hAgkxjPFW
	 G7ecpw//ExumPYSyjtQdwSQghG+1u1F5oXEEpmoRWqXWm0CLk5g9krVj0qLj7Q64SC
	 rSyArhe0AYRxAreuy//fHziG98wh4TeLJtla6zoY/8Ho0zfbF3ROXLNdF5Kh1xHYha
	 G4m/6aof4lEaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 61087411C6;
	Fri, 18 Dec 2026 21:57:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C2C71364
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A8DF440737
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S048ni8-7XwQ for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:56:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CB11F40070
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:30::b"
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2607:f8b0:4864:30::b;
 helo=mail-oa2-x0b.google.com; envelope-from=trini@konsulko.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=OCVwRfCK
Received: from mail-oa2-x0b.google.com (mail-oa2-x0b.google.com
 [IPv6:2607:f8b0:4864:30::b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CB11F40070
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:43 +0000 (UTC)
Received: by mail-oa2-x0b.google.com with SMTP id
 586e51a60fabf-462dec1c4c5so1090298fac.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797631002; x=1798235802;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5dpxps2byUfCUsHXx341yXTfBEyv/G9qBsYdVS3/wuE=;
 b=OCVwRfCK39ZjJY9Aq6Fj5msKoMjnTbCKYWt//uFz7nDk95q2sp4TTfCPlQgjI/tqNN
 GYYD2n3AO1li/Y8BFb9IvsSNdPSFO9Gsl4giNkDcnJKspssR2CAH8LLKpvOmsB7Sxp7/
 pQHqzSi3B+H2QTOxz5Ws7vpczKsdSi7Rhgdoc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797631002; x=1798235802;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5dpxps2byUfCUsHXx341yXTfBEyv/G9qBsYdVS3/wuE=;
 b=lDkS+ZtbApRsH3Fh+CZGM+AQ5kOB6+fqwrPhwlgr3S+/1vK0ttnTz2HBa3gMMR7QDQ
 toVaxl5H/kMWae3IRjT1q0F1tYaZz468vEFgcAahyqgC9MAnfCxkSgIYd2Q8tI4JXOfS
 jxpl7xgzuyaTB8OjfztQbRkhQ9n+rjVDFZMmMkzURjx4uLJO7tZBFa2BigbdHNFq4fwr
 /lwMYeZu75mJZofp88P4F2PciIA3w6C6hBnseqxmFKJHn37Gp+eER2lSMggsu7XAeX6M
 ECC6N6lsBRdoHg7nTbsYEhDklvTDLlILb7kddPLWQSosFquep1qlPYadjytivzf3T5yS
 ecCg==
X-Gm-Message-State: AB4q+uFXX68nK4O5dLxY5sfRIJ7MSMBrF7y2/uCfPrnVNuUick2uQiZJ
 Y2v2mNXlzzRRqFLRnlRBxPOyHju7G/7c7GXEtPxQVJgqaaLMzCdCS2DCulbriTw5be/uFgCQ4VC
 gUjc3L1vptYK8YIw=
X-Gm-Gg: AZFdTZf35E0ooxTqo9IO9fIQ8FKRQentaDKovdjCQx/QRj9HF5zwMtE8duEEd4sya/t
 e+5ZipkG7ESUBxDL/ZrzxwEsDissWuJA1fHli9HH04ZFna8yGdInAwReCeU0osJCWVzdMjJLWr7
 DQJPd8eNvBYc1GraffSsCJTtSwSyIhdJwA6ZNKcmu8NzR2QWNvVogTLiOHdQipQV94pe0deB3vb
 wRhG0YTH/RTNExP/sXe3/I8aewL8Qhakkn6TMBmIcbhdUHu9c3V2a4wLmBfR+YJ3ykN+PybXlMF
 WH+uAS6v/VaG32ZixOuwGT3a+hVbyP6VHbCP1+b6jCY2KPGjQceRTlqvJDWRAbB0Rk2zpd7VxZO
 oyes+TSTfyJx37rWLoR3h/qLMkuBdaMAUZVfhyZNdIbOGvW3S8ZhM3fruhDLA03CPArA/qHvowe
 mqbOxPRtVzfroYfIPg9ZAObve+0LsW5Ahi7Uu5ugOgmmTQywEvRGqEefJe01O5XwTySGHur/6x9
 MQlxGQ0LEXsU/y083gmXjmScn2GnYq5QcvaIh8k9JrJnGx364MZgMXOaFZzb0Ypyuo/NIhlCPwJ
 msjomppQdeVNb0QjU4ZnbhAHXokaW197VkLlZ5swg5EhDRW+oJQbqwJkW7DTINfjpw2uib1XH07
 k5MuiR3s3LMlqEjwq4kt3C6Men8b4QA7fBPq6cPYjW6QO9Z9PxZXzsF1p6QYV71cavIzuXwUK3S
 QbYCsp+W5fs779eU/FLnGceme1Azx2qn+4EAeXymWvzXlVjXsLbl4=
X-Received: by 2002:a05:6870:b2eb:b0:4a7:2ba2:61e3 with SMTP id
 586e51a60fabf-50c8eed1976mr5479464fac.38.1797631002269; 
 Fri, 18 Dec 2026 13:56:42 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506baa1810asm11430308fac.5.2026.12.18.13.56.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 13:56:42 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Fabio Estevam <festevam@gmail.com>
Cc: u-boot@lists.u-boot-project.org, Ye Li <ye.li@nxp.com>, 
 Alice Guo <alice.guo@nxp.com>, 
 Boerge Struempfel <bstruempfel@data-modul.com>, 
 Tycho Kirchner <tkirchner@emlix.com>, Clark Wang <xiaoning.wang@nxp.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>
In-Reply-To: <20261218181843.113561-1-festevam@gmail.com>
References: <20261218181843.113561-1-festevam@gmail.com>
Subject: Re: [GIT PULL] Please pull u-boot-imx-next-20261218
Message-Id: <179763100122.1640626.2235947973476804005.b4-ty@konsulko.com>
Date: Fri, 18 Dec 2026 15:56:41 -0600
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 15:18:42 -0300, Fabio Estevam wrote:

> The following changes since commit 7f0813d8a879f006d19b7ed9fca3c8b4a1d828b2:
> 
>   Merge patch series "dts: build the DTS from a directory outside the tree" (2026-12-17 16:37:07 -0600)
> 
> are available in the Git repository at:
> 
>   https://git.u-boot-project.org/u-boot/custodians/u-boot-imx.git tags/u-boot-imx-next-20261218
> 
> [...]

Merged into u-boot/next, thanks!

-- 
Tom


