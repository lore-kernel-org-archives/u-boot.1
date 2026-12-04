Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF66606A32C
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 14:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=H8hencQl;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Vv/9BdWI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1535961BF4;
	Fri,  4 Dec 2026 14:31:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Azwf2kYSg_Vl; Fri,  4 Dec 2026 14:31:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4984661BAC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796394688;
	b=rFaaMPGViS7OgxYYRNZnIA6iP/Hsspc/ENKlCWsi8LOnGk3iJqFdftAOZzEoF2PSX9Z5
	 Y3YmwvVolm0GRlJ5x0KNGBDkEfimpNp7a50gAgKTiA2bDLfAd63xH4xwFPbptkhCNK0Xo
	 41MaQUIDk+yw+sXFFmsDdrXFZxh0LSprdgNAw+c6CrVKZBITGJltsUw42z6JLVFMm5BmK
	 R/R45AbhPh9fPoG2mIH/5r2hhcFr9XnFj9qSqUJTcKp5cIsXbnYkgb7Maebhmd0T4Yv9o
	 09HCGW2jKX4c9JhI3eNckqShiakMBWJJS6hiZsQ29IT9jdtEs1erMOZjZok7Ctntx4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796394688;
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
	bh=1IgDwHpw1cPK+o4UctIKR5f/Ffng/ouDWpu4/kKdNqA=;
	b=sGvKWPgP/62KvhEudNFddYfP7yr7a42tOUV8mHvo8fOUbu9tXCBmLf+63guKif7BLKZ/
	 XU0gak/6hU/BuOajgLs9vcj+wz85we0nZO5bw42c25xALR6zn7xwt0t6pyt7gmdUjOygP
	 s4SnZGXYoa50M5PmsqebuB8PlFM6BlS1n6W4Z5LYLlWKn6gSVQ2t6QXIyISK76/PzZat0
	 aQN9GVbtJ5iENPtrza3CatH9FNdUDndKHjy1dh8Zu6Cfo22BTLKu8zJXuXp1kfUHagRhy
	 2lEo3AktqmNHDVFRA+vYJYlrz+BHX7BgSDUFOyG/9ww6tdoquOMArkTc4jmtxd2v6pw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796394688;
	bh=1IgDwHpw1cPK+o4UctIKR5f/Ffng/ouDWpu4/kKdNqA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=H8hencQlpCQOd/Z/zsnHvuD7oXQFguObM3+YCJBqjIYwva+6PU8p12Jt+ycegUHcO
	 k7sp1mcaIXqgPlyL8zUUFlD1BPS9zN6msarI6//e1xfFfzwGmDGqpuB8BZzh9+vGOd
	 PVV+zmqJYIyv8C6mx92Nqe6HLaG0PC105iErWCI2Z2GYkE1g45scXIheJt+NLrxkiO
	 JNMOh4qgLXOXvjFYVb1WNdr0xRlv1ou3EFSzyQLofOjkE8UmkASxGdxRRj0a3nR9g+
	 sc2VL6EyMVl0RpMq9XW/yvd/JO23Y/rf2tz6HTYVRgilu07BzqEIhE6N9Hp3hZ4gJc
	 kOPyYg1uYjSgg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4984661BAC;
	Fri,  4 Dec 2026 14:31:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 914BD9BA
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 82FE585F40
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q33VnPEuN1BI for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 14:31:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3E914846AC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=Vv/9BdWI
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3E914846AC
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 14:31:24 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so826764f8f.1
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 06:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796394682; x=1796999482;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=1IgDwHpw1cPK+o4UctIKR5f/Ffng/ouDWpu4/kKdNqA=;
 b=Vv/9BdWIyj+HftkmFZJR/tMs1R1Ph7hdrDGNLZGq0IUOqUVMcjLdus/zKNfZK4Rkcp
 98ObLKFac2mSC5sJeZg3TMI9LyYjQXVpt2BBbJS4a+IIEaloyrpoTDXF0OKBq9ak679H
 vE4V4rfywgl1z7rbb0GldRxIeDSgGXphCzKLT44CJYmY6kG/JZbQ0Z++ITZbGgh0Itab
 S9HDp3zBkMo9gEnTrbniyPiyAyPkkmWHFKKjulDcalOq+y1GWhnrFoJlzbnTh9KAUlFp
 Ef76bud3U6JJ71mSbDnLAPo2CDKssJrN+8gvRFHvoWnAae3qphe6wFAo1qldOQ09ezvB
 y6jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796394682; x=1796999482;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1IgDwHpw1cPK+o4UctIKR5f/Ffng/ouDWpu4/kKdNqA=;
 b=otyrbgua+FTXlu4DpgdYt6/MhLVBcFsUHZaZZsyMb0PQ+N/HNoeF3M+OxHnOZoei6y
 Mi/ZPEb9RuT9QNVLxwHYUWplC8cvxfaf1k+hoL5+U7SSld6vLktZHCywraP4tBxUUHhA
 hZMbZfejW2ZPg8H/1WZKfqmYP4q5zsOC0sXlyHkjGv5qU9wzaTkcmzxeUuAwx3VB+xvW
 rOW5hSAi4VBR6a5vVRbbwHjjt4ROVaRUYqJEQucOII9vOTq7fNe7F/9LS4lluexzUEO6
 CaVNVJ+qyiFLmS96otc0YoE6Bf1qy2IUDit1v+Wh0E2VnK1kPW4VbQQnRXpn7+0bWPmp
 D0lw==
X-Forwarded-Encrypted: i=1;
 AL+hErHi68/c8/+/fUDS71PsrjMO0qaJAlR8x2EnpcvKFVwUYx19h7vZ1aevW0SUEQRH4G0kGvJyp8M=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH35lAcNkQwRUNkIaHQ7ct1Z5+kjRLqIWuqE7JtumIxT/zPpwlj
 62pHd0d4rafNPMEbta7ptaQB4SDMegtHHMegaaJix8q44RK7Hxvx3OOmhwAna+sKWRM=
X-Gm-Gg: AZFdTZeEBrg0Rr8t4FSa4F0P3qWEDHShouw8ADd2V2awmo920bEhImwtsaRum7Cybkn
 M07r9MAdiumrgn4RbjwBfarzFrURnrH1hG5bbiKg0TaJQkKTJpH2Czh3NFgV8Gi5Dp/AeXy15FX
 LjLrFoGa+AHqd6lfFclC92wEBDhYWCBI5OWi5CLs/tq6kEKCiKUjQA0af/abl3Hez5tQOjiqDAL
 2+cjKO+P5V5Xsl6m4XN7kQUup+oPWfVC5MxSRrFp+6ewDbnMwCOqxCBLeBNw6UjIOQd2KurTvaO
 KNgxJkz4fxTRkA1xqv6sONLEQ7gE+hdwVU9RJkbw0J8ypv8nBbymTdCK/CDqj4kmvlz6xNoPjsv
 h1BWuWuoDpltbmjuYoY+/axBXhII70TmcCKQuok1BABceLJgNdmMdkSP860vMEcF2h9DAPDqG13
 Jr9vMQ6F0GYaAwWyevddn8qT+0NQY4tcK2lCIdqATAAqZQMkbngSNW6rwxAoIvUbZOMqnD32mtE
 a2zWMyp3erzLeFEFVpsig14DIcrbb4+zqS7EFi7Ny+OhAAV4uqa9dZZek8g1Xk9V2dpyWnwH0f+
 mBuP/6L+Y2TKPzbjW9KH9j8ecWE4cQf61Gcevv+mfxylwUrtkqQ=
X-Received: by 2002:a05:6000:4714:b0:4a7:1613:7206 with SMTP id
 ffacd0b85a97d-4d1ec16d2f3mr3793364f8f.47.1796394682168; 
 Fri, 04 Dec 2026 06:31:22 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad3a5sm7037333f8f.9.2026.12.04.06.31.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 06:31:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 00/11] net: lwip: serve Fastboot over UDP and TCP
From: Guillaume La Roque <glaroque@baylibre.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Jerome Forissier <jerome.forissier@arm.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 u-boot@lists.u-boot-project.org, Guillaume La Roque <glaroque@baylibre.com>, 
 Tom Rini <trini@konsulko.com>, Quentin Schulz <quentin.schulz@cherry.de>, 
 Marek Vasut <marex@nabladev.com>, Michal Simek <michal.simek@amd.com>, 
 Kuan-Wei Chiu <visitorckw@gmail.com>, Simon Glass <sjg@chromium.org>, 
 Vitor Sato Eschholz <vsatoes@baylibre.com>, 
 Carlo Caione <ccaione@baylibre.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Mingtian Li <limingtian@email.szu.edu.cn>, 
 Mateusz Furdyna <mateusz.furdyna@nokia.com>, 
 Casey Connolly <casey.connolly@linaro.org>, Sam Day <me@samcday.com>, 
 Pengpeng Hou <pengpeng@iscas.ac.cn>, Alessandro Rubini <rubini@gnudd.com>, 
 Julien Masson <jmasson@baylibre.com>
In-Reply-To: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
References: <20261201-submit-lwip-fastboot-v1-v3-0-bcde28f6d2f2@gmail.com>
Date: Fri, 04 Dec 2026 15:31:18 +0100
Message-Id: <179639467885.4144025.14442253427094182026.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796394680; l=258;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=w/M3JcpVxXc9n5ekI4mz6lWW0olf5frlamfWJ0fCDOQ=;
 b=zyJfbAf4NAOLzba9YJ1IWQ5yusAiKC8euRwBNvtX2KFuRBjrIinazzQH+DXgTgC/MaZEGQ5Z5
 vMet86W4xbcDYD5MUjxSBAod8RQPwZdlOmf7rRHy4ImNVEKnVxGvhf2
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Tested on sandbox with both legacy and lwIP stacks (UDP and TCP
enabled), every commit builds and the fastboot unit tests pass:

Tested-by: Guillaume La Roque <glaroque@baylibre.com>

Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
