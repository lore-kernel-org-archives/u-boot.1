Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C70C606A31A
	for <u-boot@archiver.kernel.org>; Tue,  1 Dec 2026 23:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=LlVVXv0p;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AWkjJIOP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 39C5281EBD;
	Tue,  1 Dec 2026 23:44:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EkC9alfMAu3V; Tue,  1 Dec 2026 23:44:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3E7F181BB4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796168674;
	b=NjBxdKXjoWRWDdPLXSqtrGgETGlSCzpgexEAEVv4oQt4mrZExz//0NWjGiPRSZ/R7wKV
	 Q+m85925Zmt95FyKIrALQtbxOGtaFwjKq9MQVukj75tOopj3l9mpOmY8kkDKWcL3sjLkj
	 Lmn0FztYcOXBmxEVyuC/iVda7J6CzeifDdSTqIjS7dRqoHXHAeuzgsUqafMUOoFfFZv2g
	 feX01SgUu7kYzEEkR05NSLZikiTf0UYBXyodo+pjGTHLmIVn+mdyBYmQKEwkAZ/Va+SVO
	 lrYqqEd9Cb7lwDPH4yQXySxUPV9ie5TyzBmCtmZvZUtpGmKrt2EN+ugjM2nQXD+ikiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796168674;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=VYZIkkEEd2v2vJWWod5kS3T5OOuLfYfKerIMdOZtpds=;
	b=T5WiJv7mBVpQiMrFxWDeRQ5qLViwdvQ8qlABhduFTUwft1m7EsQWgp2OTQkvHdaPBi2Y
	 hHy/HbXu+82QMad9NZyauCnLpWtBH9zS9Tc58lt0uBv7Y95LiHU3lA49Beb9wNIKF7uF6
	 k7n3Wz0hd4Jlx1Lt9ZWTyvT2FFSqAM9v8lvNzP2PZ2ZdDb2h04upYlBRMwNa4hjhvZVlp
	 esU7jitExQk6g8YZKxj+i9NIyM0SyefZmFZZzYrSvF6Aw3HWGCQtHWgF45065f2iTEkAW
	 xTh/6GxhZMRzBCyIhLvpop7YBSIJnreoSboAzAzM4WNUIYHK7l9RJ8xUZN8VMIRVwOg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796168674;
	bh=VYZIkkEEd2v2vJWWod5kS3T5OOuLfYfKerIMdOZtpds=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LlVVXv0pggyNHj4GWqmd8qhhuYL7B0MtlLk/1DB8r1gi6fQQmunfqZULiVOYPGIBA
	 DX6iYaO393beB4jr1oNdwlUNAWLMrMRRiRb3kZbrIMN+wb64lsFxEu8BtyMQyAkwUp
	 vHzkzEY7ag/go8TIwh05IiMVzUWbjvGeqfAQKP83IfNXxC4IQVUjYp/3+8QH13k0+1
	 C2+dVWKtddcLXZN8PlOq/F/urY/6pNfGHzzsrB3jYImuF1/fvH6Kjf/Ny8s9jHFcjz
	 LdTnnycbvZfYDa8dV+386IBMcp8gnq0+i8y6s9VlzcuyfdPkGlPnLeGXh6Ct88b+sy
	 dJuCnj+YQjlkQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3E7F181BB4;
	Tue,  1 Dec 2026 23:44:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DA0DE325
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:44:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CB4736085A
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:44:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3OElu6BAia-b for <u-boot@lists.u-boot-project.org>;
 Tue,  1 Dec 2026 23:44:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C02BA60730
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2b; helo=mail-oa1-x2b.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=AWkjJIOP
Received: from mail-oa1-x2b.google.com (mail-oa1-x2b.google.com
 [IPv6:2001:4860:4864:20::2b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C02BA60730
 for <u-boot@lists.u-boot-project.org>; Tue,  1 Dec 2026 23:44:30 +0000 (UTC)
Received: by mail-oa1-x2b.google.com with SMTP id
 586e51a60fabf-4bd734cf350so7198550fac.1
 for <u-boot@lists.u-boot-project.org>; Tue, 01 Dec 2026 15:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796168670; x=1796773470;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=VYZIkkEEd2v2vJWWod5kS3T5OOuLfYfKerIMdOZtpds=;
 b=AWkjJIOPiYXOtoKIZMyDCJdim64r7kMCuq9vehiUpOtw+AIWpAymo1bpjOHBWrGAYP
 atgfu7Y3wwtPQVICjM5189hEjkQv5p6qfliV6NUXVOQ56QQc9RHb1zNNNgcJFjbj+4EL
 vOz44TmqfahHeiOEFmek8QFFmsDtPt7clBbEs5MM2sWuLZPXfTIdYM0y/ggX/4uQf5ha
 vTts4VhQ8iY6o2H75V5jNGO7YiW/htgmO1jrObrdu4MqlT1/5oIgr8BFJKIkqEA6ijrL
 5KPyKE7G3/3GQhfsx89VsI8ycaYbLPMDX+8QVL5HbXFkUQn3brImVX0AbkGmtiwPrass
 0FlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796168670; x=1796773470;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VYZIkkEEd2v2vJWWod5kS3T5OOuLfYfKerIMdOZtpds=;
 b=ClBDSrkoKutuztqpeJkO9CXX+iBGEjt9q5OZGyrB4KyJFcGPPTfo3uz2nKXCjh0y+C
 IAxDAe64M4cIUJZcKVNGS37LznYtC3s0kZ3gCVaFbmvO3SDYfOQrwlrySMUGZaNb5/c9
 bQogmQFyDcoLbqUpxgiCMXZF9qYpvP6TSrJO3JW1shBcpRCDx0f3KxpGUIZJXcL7FZcs
 oP5D65sqqiu9sNVLmzNzS2luJg01JsQTLS9rTKtKW4Fhi4EgUCjqROqjV0ZsYHHL9buL
 /3K4dGZQARhH9Sg66i/nfSIlIjYen2UdOGVV1phj89CmBPRSbcfYFdsaRZhiHJwr9btn
 T4rw==
X-Forwarded-Encrypted: i=1;
 AL+hErFXa4NG22ioXiS3fvc2PAtPXuqHhey1FCkv7VdAZ9R8Tpc++/gXM1G2zq2OTBGd5SaDMGITSec=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z8jNKy1rZgNxRqO/EFzRzsrrxMjEd+oJO4xr2quBcJdDQ4P/cA4
 ibCuxp/uUv8SpvVM76N5SiQt1lq0d7VNFRVifpk0bBCqZjG3bc6Y592u+RH+G9XXygs=
X-Gm-Gg: AZFdTZf+SN54ZPhBcvMKzwcqdQ72mtojyNjtcku+4rAKMi5+GrJzz1olzSUJ6r7tN8z
 aLf428TH+2ezOdS36M8CwGnthBRr501jlHCxSE5bzUsQcLqFO4sucz+3/Jn6TkThvP5rL/WijKJ
 4+xVln5bVR1co6EC0OlWLDbIkFhQQLIIDDjAmkO56/FIKNqE471c8vgCCrBcwxtpBLNIHaKDTSP
 UrAB0V3doHmqALZAcEeLsaH0NPyXXpDIyj5P5j9IUTEnfGepzEcI7ovfAczKrbVh0d1Q540MAW7
 ImDmxlFH8FQUKRe3kcyHG/WgrI1jhp4UTVh2QQ5Bc5oCo5au0yNNvnV2zA8OgHy8fDAF9AZV4yZ
 cMgsyUjs46SESBFIhSLF8eTsDlxbGGjx54b9Xsf2t6zYLiwu1474Q/s69sYOrwh8H1tZnU6WGkf
 PeDBAZC/kZcb/XJzXCPvDiTtlaP+NNv4qdamNOTyLyMyFjLWiYPRD3IRQ76/YmubgqxtRYdZ1Ra
 ZY6ZShxOI1fCCcJCrKuHrY5NAl0nXRet4lGATy/QCHUnpL5xvpreJAIM2OTme8Ru/RueW+JuoiD
 OgCejb6b9Ysyk87mQXynxQPVHp3Tvb3/o+ocHDgL0GBBWxcznKl3tg==
X-Received: by 2002:a05:6871:149:b0:4a7:4ac3:882a with SMTP id
 586e51a60fabf-4bc7d66980fmr34272651fac.6.1796168669927; 
 Tue, 01 Dec 2026 15:44:29 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:7f4f:87d:32a2:1768])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc61081159sm33316255fac.15.2026.12.01.15.44.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 15:44:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] binman: Fix SPDX licence tag in lib/binman.c and
 include/binman.h
From: David Lechner <dlechner@baylibre.com>
To: Quentin Schulz <quentin.schulz@cherry.de>
Cc: Dale Wilcox <wilcox101@gmail.com>, u-boot@lists.u-boot-project.org, 
 sjg@chromium.org, trini@konsulko.com
In-Reply-To: <0c1a45bc-3779-4457-b35c-e25ad3c534b6@cherry.de>
References: <CAKtUr1Uu3rg9KMAYtqOnYNo=ONu=X9XpDbEvn0tcEyZFzP5=iw@mail.gmail.com>
 <0c1a45bc-3779-4457-b35c-e25ad3c534b6@cherry.de>
Date: Tue, 01 Dec 2026 17:44:19 -0600
Message-Id: <179616865900.3054856.3826728236882627862.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1413; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=xZrQZnCuK400VGxn87v1VHKKxneda4calLuWwSeJMiQ=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrD1vTZ33uoOFKVLhv7m6b/7TkA0Wt0QxoYkgdO
 g5aT5LbmTGJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaw9b0xYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AADYIAIcAyJkLOyr3gXF18PgLeq7lw54uaNXbSHvmpOy
 c0iZY5DrdWrWHh6Vwecek9fJQ9N/MmwWxC/mvApzsakAp5W2XEFc2cLR5dlXLrdc5w2HpsV6EWH
 m3CrFzF3V8Fr5Jxkq1K6O105KbHK7LWexSlrYeBAH0YxU63A7vf40K+cJsekBlemb6jaqZl+wb8
 1YS88WJVNJ/8GPSHj8Vyi95GH2XtBV+iWNL/R1Xbo6DmVxlFKszumuO6K69YwVkbLy7yiI4elD1
 VQmCmKk0b+oO+2Q8xkDR8iSj4wvALBSJy3D4OOTgpMwJTSsdZbHr7HjshIJvqANQ/lqRcu6ywLb
 KAhE=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-16 15:54:57+01:00, Quentin Schulz wrote:
> Hi Dale,
> 
> On 11/16/26 3:49 PM, Dale Wilcox wrote:
> 
> > You don't often get email from wilcox101@gmail.com. Learn why this is important<https://aka.ms/LearnAboutSenderIdentification>
> > Both files have carried "SPDX-License-Identifier: Intel" since they were
> > added (between v2020.01 and v2020.04), although their headers say
> > "Copyright 2019 Google LLC, Written by Simon Glass" and the rest of binman
> > is GPL-2.0+. "Intel" is not an SPDX list identifier and has no text in
> > Licenses/; it looks like a copy-paste slip. Simon agreed on the list that
> 
> Source?
> 
> > the tag is a mistake and offered to ack a fix, so use GPL-2.0+, matching

GPL-2.0+ is deprecated, prefer GPL-2.0-or-later

> > the rest of binman.
> > 
> > This patch was prepared with an AI assistant (Claude).
> 
> Do you *REALLY* need an LLM to change two lines of comments?
> 
> > Signed-off-by: Dale Wilcox <wilcox101@gmail.com<mailto:wilcox101@gmail.com>>
> 
> This is not a proper signed-off-by, please remove the mailto: part of 
> the line, you have ample examples in the git history of the project for 
> how this is supposed to look like.
> 
> Cheers,
> Quentin

Patch doesn't apply cleanly either. Leading spaces are missing. Use git send-email
or b4 to send the patch correctly.

-- 
David Lechner <dlechner@baylibre.com>
