Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09107606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:50:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZtjJNLwh;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=iFgsVu3S
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C4588606F4;
	Sat, 19 Dec 2026 14:50:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AG2CFb1qDkNo; Sat, 19 Dec 2026 14:50:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D27E760747
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797691850;
	b=JX5lEt+2KvdTjTllN3f2blgUs7Mn47cyhQd14BHrYf7597fFAfL4IObkpegg0R6TLdHi
	 SIJ0Td6oyoHblq+S3foS1XGKc+uSLopXunZ/g99eWffG+PcDS030BLBxfXfNEhtAPkNt9
	 oXvpXggiL8QEPn5/cHjs0FzUtxITQIxVH06el0D/mbIa5YE4wMEDsiuVCdZR8I4sAxtOZ
	 bLtVJnhItFqmLOriYevOlEWWkcIP7ARI9ViNBz8aIVcBFM1bRzFpR3X2b4iaKxbZkQbCI
	 /zpOjCCvMdJqRlLWRySmv6XluE7vhD6W9fzBn/UffnbechY7hZLDZfuV/8oAfe9HlsQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691850;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=GXhqXHB9nOda3zf8uO4nX/xveapuuHnT6lXf8J9+kyY=;
	b=HPtZKO9kJY5sB5W1x8pvbkhpc10VUWSj9ENqXn/0tlzmaWDaavuDluUTWyBk+hnt3r1/
	 E9pjTcOLGP+/O7zBWrv2A/Hp1FKCA7Q8mnw1/tmmSz4zFrjJcwE6urYqGRWVWovV/yH3u
	 U1lqcdBrANpemvuWX6nWX7tSQ0GqLI8Z+jmzWnkMvDZ/L6lnL1Xr2mS4GxeYpvsG1OV6E
	 pBqHuADEaN3iPOlTk40XWN7TOEvrOGkqdm+7XcdHvjj4fQ6dCiPdZ7n/b93Y18U+cPIpZ
	 8/H+cJyZ/30ZmjKC/mfYfg+TZbH3vs7ypG0OmSg/np3jgaHR/WMLiqta/DKJ2FC+MkA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797691850;
	bh=GXhqXHB9nOda3zf8uO4nX/xveapuuHnT6lXf8J9+kyY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZtjJNLwhvdYE7lumlCFrR5EhX6w8Jk6J3PkTq35mI6PpeOJyJcYWGygbhWiq7NrPS
	 /iILnNbGkl9tnx1wZTs3ZydXd3viyxsaRAUPHCCS2S3WHZefnkx0Vq57mKcxYDhKe7
	 s+7GsAULhb/Xz5EGKbNSMHHv9BMB6nxnE3GaqhzHk5wMj/lcYLUSvQcxfbEuaLI/hJ
	 ZWhqdp+40IhsyA4U1VfyCWqhV6m/hFnH8dc5QBkRu8AHBESanbbNL4wbJJN2K+E7vK
	 DrDVZQWtxVylN4/8xOEWkS9etfJpR94TnVgmhesgknIh3PE+8iJc3kg8sHLGNxASuO
	 vVdJHnVdOMLew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D27E760747;
	Sat, 19 Dec 2026 14:50:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 91B601A6
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8376C8222E
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n2ifxBN46lit for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 14:50:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E6A0F8222D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::235"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::235; helo=mail-oi1-x235.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=iFgsVu3S
Received: from mail-oi1-x235.google.com (mail-oi1-x235.google.com
 [IPv6:2607:f8b0:4864:20::235])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E6A0F8222D
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:38 +0000 (UTC)
Received: by mail-oi1-x235.google.com with SMTP id
 5614622812f47-55650fe1f0dso1728669b6e.2
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 06:50:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797691837; x=1798296637;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GXhqXHB9nOda3zf8uO4nX/xveapuuHnT6lXf8J9+kyY=;
 b=iFgsVu3SCfuza7wst/eZnrsX9beh93blq0Mrepxa8JopZ8Opqeh8bMPwA4y/ztUoc1
 9CV9O2PBdbarodbQKmvV1gwUbQ0fMZQBb7F0QFH48Ev+Xei3dFN5YUOvnG101o0nlDsF
 hNWGsRooT9fJvI5Cs7U+FP4Ot3AdE8UypK4rM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797691837; x=1798296637;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GXhqXHB9nOda3zf8uO4nX/xveapuuHnT6lXf8J9+kyY=;
 b=AvQugRDEZYwCb/QlDeXBgjCFhVLGNYtSk0+hk5bfz5uE9hJu5xy8TX6I3uoxyEqo8e
 lSZHCTf7VXFogAOv5gRzxoohpivXdWlKrS1pCBaWUPlns/W6pIdZzRXwA+VdFU0bDdGx
 U1/TH8Sif107cd7yTI36mqTiVqS1ktG49SZ3eOaYDNTeyWgqlDcb6rsrImZQcXhxJL4p
 qLLi2QNqlYEVmodipULSIIW2vZuLmBVUGzT7Bb2Im/H5/M7SmxIFh6ucphiqvp0CXXAN
 0qWpQK28I55uScX1r8Kq/oo3GQ4O0TRMZS+YUPRQSULzlsa3el3b4sFKUejYMGRZXPeB
 eKzA==
X-Gm-Message-State: AB4q+uG3Zke0kzsLEa0d6xUPZYuCe30UCBmuasgo9cGiuhnB2RIR5lMO
 W9sCXK2XU6FqplYr7aeNFaCoSt7xopJ1R5cMyZKzQ/qbEWpC4nO9k+7/SL0dSWHTW859eAhRXwo
 rzSAARs98TJLo
X-Gm-Gg: AZFdTZd+iPwzlj+v1GZFrQj+vMcBwD44mXRrPbjiixtdqn/xSRgFHp8BhFfhDhcuPMX
 1Ouz9Oq5aY0mS8SO+jgzbOsLNGAHRawbkt1ODPW6uB25JmUS6mJg67B2KLZnKjB4DdeAT6V8D1C
 3b7s2z3goWYg66F04O56X5cQwn2Rv+hfpRNLmwtE6h8rN7kXXM1WoNpG5A5OWEkSbBH39akNSsI
 fuW9liMjtK/JvA5sUzzwxuzxVWFnzyEvm9IOIMh3fXtSzx3/LaLZi60MfREMlYD9XP3ZzGWaINe
 W2ouOZ6ZEUabQsymihP1XAbldm+AjAj5gifsgmxnNQHbxE/OgA9RP5oKASILipj9c7rTr9BGvCG
 cD0hy4fGn7uBqhqYiYYMDRHWetHXyn5zVxUDUaIxUAsJNPET7y16BKuKFBv4+ivdXmXBDVFztrT
 oVnO2uXu3qlB/Vly/8mu7umlxK0EOthpbHFvD6QtrZd9tgIxxU6ryEuE+X23qGdxcJmz2tfzGHj
 8n/wL2sL99Bc68kOyb04j+LubNmECPaiARLeh1/vw9/gMAAK3BQUdM8VPkTOvE7dZS3oz5UQdaU
 /tGH7C36zUnc5GfXlavtDVHMqu8rEfE6qSC2E5b810jGE2smEN1vKEr7aP7b94CvuAgSh03Ff19
 8DLgIii91McOlPIChSr3WFJ8KlCPRl1VgTJZtFJEZL+gy0HohHM1976AsM9NsohoJP6PKRfOO2R
 ULgTMfWh2fbkCBvYqxC+xEI2oJxXtxulPP2VCeGDa1BeeDbbkRvOUs
X-Received: by 2002:a05:6808:10d3:b0:4e9:df3c:c45c with SMTP id
 5614622812f47-585422c58b4mr1610694b6e.19.1797691837596; 
 Sat, 19 Dec 2026 06:50:37 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-585664aad72sm1323205b6e.8.2026.12.19.06.50.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 06:50:37 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, 
 Dilip Mallavarapu <dilipchowdary21@gmail.com>
Cc: joaomarcos.costa@bootlin.com, richard.genoud@bootlin.com, 
 thomas.petazzoni@bootlin.com, miquel.raynal@bootlin.com
In-Reply-To: <20261207053332.198469-1-dilipchowdary21@gmail.com>
References: <20261207053332.198469-1-dilipchowdary21@gmail.com>
Subject: Re: [PATCH v3] fs/squashfs: fix out-of-bounds free() in symlink
 path resolution
Message-Id: <179769183664.2134190.2390136125539321209.b4-ty@konsulko.com>
Date: Sat, 19 Dec 2026 08:50:36 -0600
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 06 Dec 2026 23:33:32 -0600, Dilip Mallavarapu wrote:

> sqfs_clean_base_path() calculates the starting index for freeing
> base path tokens. When this index becomes negative, the cleanup
> loop can access memory outside the allocated token array.
> 
> Handle negative starting indices before entering the cleanup loop.
> Normalize a starting index of -1 to zero and reject indices below
> -1, releasing the allocated base tokens before returning an error.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] fs/squashfs: fix out-of-bounds free() in symlink path resolution
      commit: 163bde38dfd009d556502a3a29b71a9c69461113
-- 
Tom


