Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4126A606A31D
	for <u-boot@archiver.kernel.org>; Tue, 15 Dec 2026 21:09:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Z4gOerM8;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=ZEx6d9xP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DE52D40E5C;
	Tue, 15 Dec 2026 21:09:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gG_4xPssCmIj; Tue, 15 Dec 2026 21:09:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F128140E53
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797368953;
	b=kNdD+IDAZx+iKMjfP3QEAMsNlPVu6QoaoWDgjdl8rxYO1CA2pOA+yGRZQliKbGbqRs84
	 1Dcd6MVzSTTUJRtlPsbLL+N2QrO671boX2Lr+AWQBDY6WELd9QgJGS9yCvjxjcuDSNw98
	 YiZ6mUyuDm8e9ZseTd8RGkcUt4sK2EEB45g1y+JO40trZKl01T8/b9TTKGxRbplIPlINb
	 0y2Y1YTdBpu2cJOe5d2z2MUvkb9ApuzA/Id13s63GKxNK0Qtx2J9XK4rmThCeCWYFKGnb
	 18iyKed67IWjNY7e2IFq4wszzVvV5GogYSnDglSu9a0kpXSSCca/S69XQFG35s3VVBA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797368953;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=RLVug+lvin02fKRJKWSRqe7q76UKIRVR7XRMaaBBA/w=;
	b=XGK5yf0cxp9o8r2mcSN+/GsYbZtwH1xDbN7v+VHfJvy4HV+JJBnTDVQStGXx6lYOCiNO
	 z1wssKQ1McSzqA+igauogQ8jx77rzw3Ei6sqk5kEwyfEyzO+V+fxOf/vPv5xumltg6U0Q
	 JaV114JmIiJ3JeC3TEyFpQQUtXrGiYZmlhruyM+3IYWovI/fPUyH6YnM3tLW6l94msbFH
	 sIZOAME3dTNJ70TMNFZvN1gAYOTH3Yf9yMcRShFSw0f5idoXPed4Kv8IWxIIABGlL1HFk
	 vaBOtPGdAn0EvUV4bY+hAuot9sVlZAQFCYUMpwXX4j33N2iDWSrvde27Li9d5HbOJUQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797368953;
	bh=RLVug+lvin02fKRJKWSRqe7q76UKIRVR7XRMaaBBA/w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Z4gOerM83NoQtFba1E3ihTcMbu8t+t/5fevnBsJjr8lDOibYwHvdr+/CK4v4Xd9qy
	 a2h4QuRJWo5diH295c98gOtbnMs8mH5/axO+gbmcLlqlsS/POGs50eOijQFAOFriko
	 rUtOnePNKHMyqad1HeZvvd1LP3S1YalzIz2oGUlgqVYSRS2IJcdGzu9BUa3RGOqjHG
	 d1vUugzjn6QzMBedQccxwMhqscoNKFVRtddcrUyjkGJtK9vIjv7Cna2jMgolZhxtLr
	 20nOxzL19W64HamPVoXqOqaEcl8pyu4hzWaL8VZBzPlHMypsw5yJAEHAPRWA+yfSBy
	 yF/0zGMfpflDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F128140E53;
	Tue, 15 Dec 2026 21:09:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 74DA7105
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:09:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6696F401FD
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:09:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OxjJoF-jujUN for <u-boot@lists.u-boot-project.org>;
 Tue, 15 Dec 2026 21:09:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CA08140634
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::331; helo=mail-ot1-x331.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=ZEx6d9xP
Received: from mail-ot1-x331.google.com (mail-ot1-x331.google.com
 [IPv6:2607:f8b0:4864:20::331])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CA08140634
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 21:09:07 +0000 (UTC)
Received: by mail-ot1-x331.google.com with SMTP id
 46e09a7af769-845788309b4so554494a34.1
 for <u-boot@lists.u-boot-project.org>; Tue, 15 Dec 2026 13:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797368946; x=1797973746;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RLVug+lvin02fKRJKWSRqe7q76UKIRVR7XRMaaBBA/w=;
 b=ZEx6d9xPXs3e4Y1hqrB839//YS2ytb7w7slf6yVWRR7xwj5xC2dEqVqsTaj6a93U6p
 KoyS4ddsqWQwIJa4fjU+LaDMCq1Domo/BPldj58kqCT5NsmUeY8Rnj6+fJ9qEuAbWZNV
 nVZrI9YZYLTgodgrur3l0D2vXLGQ8+VvA2lzY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797368946; x=1797973746;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RLVug+lvin02fKRJKWSRqe7q76UKIRVR7XRMaaBBA/w=;
 b=PFsSBXYRBexCS2nDI9KFCUCS/rJF7SQGxbgfcSH/PJs53rJYmJWAZws+IH/dLxaIl8
 Mu4y/4FkwiahVD7klD0lFk4vkdrfUzosYey3g8VXVL0T3yRtI8HDQaa8dW5XXPllUjsG
 4+Zynz5/WeRmWtzdtVOQ5owVbF0QaechZxRU/zY+ESceUNvCz8B7bnsQzhouwByc5A8X
 DZK/nTtHbdygFnXnckUUC99qrwWeJof10XAY2ZmGljMOzSzhcA6juer+cOT+nJOHjOjk
 N3cKOoCI/HUXoMQv1fC3D7FX3qMuoE6nsM93kADzXN69Gq4xeMHihuQo2g9CgGKCEdiy
 xHjA==
X-Gm-Message-State: AB4q+uHyI+rGhOYKxPjUfx5j6WRpEKgD2v3ua96X15bt/k6bzBb3byzc
 5MlYUBCwxL/5p9UKi6FnLwdSKSKfR/e03QGqE3b+dHG/AOXZ/Up6nNkZy58PgF0Z5ixPGZnc1vd
 noEAZ2ifTnJ/v
X-Gm-Gg: AZFdTZev+vqDexc/gESHP6xENjJldBrhREQAXa0VYVgXZnM8m46R4PeoyMicj5cTUei
 uApWdCtL4L1cX6UkEm4mqJdrruCb/4QKhDSReK7I7kef5VoMxEWs8cB+0EKHiJQMLZ6ynN78xV8
 uNOK/X0oPOF6QpP9AW32iILMVFW4aaoydDAzo+8uLM9XKAmFa83+GUcHtBov9pJfPJJ9ZX7tb0K
 T+ycaDZ472bV6sym5I4m25wuxIWyQrKyEe/rUeDwsboBNqU1jGY/rWRQYe373ccB+v7nS7QVtSJ
 92/OM0ViJ4v01KXmUuueDgmZM7YS7qM61W6+wB/0HTC8p8NcWU5a6ShTZTbeQmcnwWXQK6fDuxF
 igj2eO2qQNrwk0GA6SdOsGQg2BooPd9c9o+xZMO3AKkQgyDQp/N8lkLb4Bbad2zk8AiqCTnE7Mr
 EUMykCFxVgUx4U3+mgl8GhjkqReNUoH+PvKDWaZEhLBN0Di2ErLT9z8niwi1OkBsjI6TLsG6odX
 mNNknbQEcQw/RpaGwfeBYLj0L+yeH1UwvoXYdPCamComEmEZNdW/DnREfsjE7lv9/rPZU+R6lK3
 VcwuyKDXGe+9Ji8gNGcZl7l+bSVtyQRnDfPsbvDSXwVvkRpHNJzlfEntyII0+mCBbhnq65I3flF
 hI+AoMwD07WBhgLs46sfr8YwEAkSF22Q1EFYZxW2YpTIGsqhO7lIV9bKNbRN4nFJ1AzV/34UMZj
 U4+f+5CR4UXbAsjZ+SdkJmjZjlxqKvHQ==
X-Received: by 2002:a05:6830:4408:b0:864:4a00:97ba with SMTP id
 46e09a7af769-86619587610mr720306a34.2.1797368946520; 
 Tue, 15 Dec 2026 13:09:06 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-86596142c8csm3049218a34.7.2026.12.15.13.09.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 13:09:06 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 =?utf-8?q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>
Cc: Marek Vasut <marek.vasut+renesas@mailbox.org>
In-Reply-To: <20261119-isdst-v1-1-c57fb757e877@arm.com>
References: <20261119-isdst-v1-1-c57fb757e877@arm.com>
Subject: Re: [PATCH] rtc: sandbox: initialize all rtc_time fields
Message-Id: <179736894594.528351.1859258171138538309.b4-ty@konsulko.com>
Date: Tue, 15 Dec 2026 15:09:05 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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

On Thu, 19 Nov 2026 15:56:24 +0100, Vincent Stehlé wrote:

> The get() method of rtc drivers must initialize all the fields of the
> rtc_time structure, but the sandbox_rtc_get() function does not initialize
> the tm_yday and tm_isdst fields.
> Initialize them to zero to fix this, as many other rtc drivers do.
> 
> This can be verified on the sandbox with CONFIG_VALGRIND=y and the
> following command:
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] rtc: sandbox: initialize all rtc_time fields
      (no commit info)
-- 
Tom


