Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E1D606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 23:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=IEpEtPJP;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=Yrdrg4D2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8343C40F98;
	Wed, 16 Dec 2026 23:22:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P79kTr0gl6u2; Wed, 16 Dec 2026 23:22:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B863640F85
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797463360;
	b=Q0o94Mai/ceKarztsjs6LACQWPFVjyNbBbOGWLtARXcXQQyL7ETOTSKhfIPUoki0nWO/
	 6SKW/dPioVmiDQH9VOtNAQ6s6e1QzFx1fvNb8gIkRncOTK7qPvKh1JviH+Cj6RY4X2cai
	 iIgzRp8eDhbId/JqHvEnEajJyFnJYn3FYyFJnXlIu0/fPQwqxUrKVBIUAETmEtSpIPzdR
	 O1YeQ+smXAdRcNAvWtuuk6eoXFs+9M9z/b0AuDcqaoydb60qcNALMF8zODBQ1gLqmXs/f
	 lHf+825NJpuQxYE1+xnfIoywWgDWDNuydOOuPfkqJRJ8maIRMPZ/AzxgeRFWiPfbU9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797463360;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=DnPFDyXlQ2DAGIRr+9EIaMnJMUJKBXl5g/ANrkQbEMY=;
	b=U6XvEI3gtQJ1bxpgvHzKA/I+DFjzfCdjoKLXijql7Dy10Rynywss90ArPijasmys5IXs
	 deshLTs4/U405+yGVyg0OlgKO4ERhIUeS2y8/ijHdtQBB01uqS0jpwtQb45OzT4FDyBZW
	 NqSPBWiG9OPtJ4da/zyGdLzlljCcXG4EU6PgmxgLUxjghPp0+e/+EQT96tJlr9RCYdV4c
	 1gVnjN/z7/IRaqFV6uAqFM9K8FyADnfsQYO2ZxoCCsl27tn1pgbsx/O+ScJlot/Ytn4/s
	 IyKMs4sg2vheXAd4toBKIfAdJLVoCEl/fYdsmOZH1kyL7UraX7nr6MTefVhb05KEkRA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797463360;
	bh=DnPFDyXlQ2DAGIRr+9EIaMnJMUJKBXl5g/ANrkQbEMY=;
	h=From:To:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IEpEtPJPkKZiw9j4lLJOl1GZXYGxy9OacfoOCb1UreUGAmuCX6JaIHig56fPkqYV9
	 ZVJVMmUqD1D2m6FkMMZZxauyFqmh1gZLXRoMcS9/r51/ZhIX+KbVyaW56sC4B1SNrf
	 sTuhkaBPHjIz1RhFdzD3XbuZ/kBobJYPuWF0HURBAJzuOwYEB6eiwliV0ay+Ap9G7w
	 ABL1ck08cz/0srwAUVQfC35HqMAwhrw1QPRe0Gr9GMgQ8NCDHPmU9M5eZtsvMUT0Lh
	 volsySgYbef7t+Y1HTfPcZfgdu7aQksxVn922wxaKJByfD+KXroShyzWfsC+GjcRPW
	 oQzYA3Q3H3gGg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B863640F85;
	Wed, 16 Dec 2026 23:22:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D5D2EF3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:22:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BBF408124F
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:22:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 41PPZX8kt14H for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 23:22:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 107E781149
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2a; helo=mail-oo1-xc2a.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=Yrdrg4D2
Received: from mail-oo1-xc2a.google.com (mail-oo1-xc2a.google.com
 [IPv6:2607:f8b0:4864:20::c2a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 107E781149
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 23:22:32 +0000 (UTC)
Received: by mail-oo1-xc2a.google.com with SMTP id
 006d021491bc7-721a72788bcso76684eaf.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797463352; x=1798068152;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DnPFDyXlQ2DAGIRr+9EIaMnJMUJKBXl5g/ANrkQbEMY=;
 b=Yrdrg4D2X7qI+LKR+gUIalEOditJTV2+7aA41Ocpq6WPTGskwBTj3Lx9pAGxwhlnuF
 WMYC5G61uV8Nk2tvZF3B/N3UBCpKB/cyNach3rqKlCCN7+NIZxsXdYEqw2PGpiGRlLZt
 huFrPW8EOtnHPgSlXdX+5DZkeV4ozHeyPQ9Y8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797463352; x=1798068152;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DnPFDyXlQ2DAGIRr+9EIaMnJMUJKBXl5g/ANrkQbEMY=;
 b=x0wrOK4EFfHOPKfuC5lUj2q5+1zY7hQ39aIeCOIzoqzm9BVHfoSVFWttWv1BG+oEnx
 B0HO1i6/2s1wYYB2iCIw4MpNnPeWVFcCZWqwfk0SKJyjcuI1/z2v066Uo5+iysvSTG2/
 bfM2tz6knSmtMbsZihRm5+oIMIwR8N88qjTcbtJPq5cdbwrAWlNxYZnCBmzyodNtbEke
 fJDqVunSxO4qEZTvRyEI/ahyNtTuQy00pwL6JYooIeoIZuRHkBuEaOLhmMy1P7PZuKhO
 Cr/7vJxkNkSW7aRrlG/U5YOER7fWWPcLWiH1BoZ9V1EEr+HWgLy7XM+42PBRxRqKrly6
 MSNg==
X-Gm-Message-State: AB4q+uHPS7i/+cDpHfHMuD4H8wQhPxZmrnm1MsgKDgJgSfRPnjQ6fXiX
 xat2aY/VUUPVzJU0GSSa3LvxnecgXHGUKlRwAEhYzmjOugshlhHj67LsjFd5asZR/uzvrKGi1n7
 AxLmJZW6px4f0
X-Gm-Gg: AZFdTZd5kThl/v9afk5G6YcljB05LoV1+V8ZIAuXDvD+0VezkCeyZtXnDhJbhWz37lu
 p4+rqazTFZv9xC6ymkhUNeaazMRO5oiK1iAsX8uLRL2CfwXtv1YIcZQ8mWOvWXVX3ZFnUBdkxdf
 027ORbqV9IA79JgDL5DMPP1B4Eos0ZmE0OhGSAQ+ZwArtCjnX/5d6Ctk+xuK8NgbMxvHK83WW2E
 8pEaMvAHCKSgFzH3WnST7CBBKK7j9Jm0xqi2Fxnbk4o97xhkntG6xhjQzN2TC2iUwdnRWvesZrJ
 LOmPmVMbXfvrkhw1YePG8ddBXrLZejLuJZs6vf9Eo/L9xbP+Hiodv9B9/GJXwjp7sqk9/fN5ZX/
 dAiS+Wv1DgVYe6TNbCGvnJdgAErJobAm9WprPDEkjekcLtCcYLqvvLGB/HDViiuHk7RuSDW6NTk
 TayAXX6EJ20DU8nBUmGxobtcxtwsYEdm68zto7ZBLqBN19ORs3wf68oL9VIYXKUtyfg0ah7GADv
 m35HACTF6NhWDtuDBPtkdgarT3E0MrRcFlkimXsOzQx4LYNmGEO6TpI2SS1/TlYYkq64XUyEb91
 HP+CjIHLPLTf2KOQoPzyP/0EFhqJWRVNCyCWcaGNuWVg9kck1VsRoHnUfXS+dcCpbqRKBdw4TYu
 QIeAu2LnKDAD9uHR0a7GgTR/FoN6poUkyRR+/X3hOffMFJz2xZ6Hkn5TY0mQKzAegphJvqNDkac
 /nVexPji2VrkMmVaY3ZQb/FMMpNBPsMqPpVyGS0f5ldO43MZqqiRXltG5zGo8Ofe28vb76d+Dmk
 iVh
X-Received: by 2002:a05:6820:1521:b0:71b:d1a9:b0ac with SMTP id
 006d021491bc7-725d4f96038mr82019eaf.25.1797463351862; 
 Wed, 16 Dec 2026 15:22:31 -0800 (PST)
Received: from bill-the-cat.tailc58245.ts.net
 (fixed-189-203-100-56.totalplay.net. [189.203.100.56])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-865961a2b50sm7267938a34.14.2026.12.16.15.22.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 15:22:31 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Stefan Hansson <newbyte@postmarketos.org>,
 Stephan Gerhold <stephan.gerhold@linaro.org>,
 Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH] configs: stemmy: Enable ext filesystem writes
Date: Wed, 16 Dec 2026 17:22:25 -0600
Message-ID: <179746147004.938081.1589522154700712707.b4-ty@konsulko.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261127-ux500-ext4-write-v1-1-0ca250dbe845@kernel.org>
References: <20261127-ux500-ext4-write-v1-1-0ca250dbe845@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 11:09:46 +0100, Linus Walleij wrote:

> Stemmy can read the ext2 boot partition cretaed by e.g. Nura
> build, but has no ext filesystem write support enabled.
> This is needed for EFI variable storage.
> 
> The EFI variable store fails to create or update ubootefi.var:
> 
>   ** File not found ubootefi.var **
>   No EFI variables loaded
>   ** Unable to write file ubootefi.var **
>   Failed to persist EFI variables
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] configs: stemmy: Enable ext filesystem writes
      commit: d5bc9ddd57a62f2e66a80eecafc16a06f8c0dd9e
-- 
Tom

