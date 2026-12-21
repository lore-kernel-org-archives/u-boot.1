Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A468606A31A
	for <u-boot@archiver.kernel.org>; Mon, 21 Dec 2026 14:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=pC7V3YEz;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kIWOZhc3
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2C67580CCC;
	Mon, 21 Dec 2026 14:46:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M-xJOa2m6Ywu; Mon, 21 Dec 2026 14:46:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5313C80CB6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797864370;
	b=WdJHXBcMfX5MpV9aPj85FdWaj1YHYw7QWRip9xBycjZQueDBYR6pA5mRq/mMN6d/dP7z
	 hXVGPUNUFm4bxMn50Qr4fe76OACoqPRiKK2d3cTAQwQXO56uB7t2ohEsWRBzQyHhLzDI3
	 fP0vx5UbhX4fXFK2AQlUu2iFVxBHRDcHVhQqb6jdunDGR2sBP1nWYEO9lfGVkixio++Ds
	 tG1gqaaTTQ9qf/ppIxfzF98HB8gjI9kvQddT9VT0I8i9744U3xoluxONMED34duK9p5WV
	 u7hhPe+wL+0Kj8IciYKvpi5aXki6eIY5ze2QqUZdg9qKsJcbSv2Rv4U/v1U28Tsk1aA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797864370;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=AFp3VXr5VR23vErXa7ITSirb9fUtNEDSzZHamO42hUA=;
	b=Rip4A3XmuteJ0m/ZBcSv0NiscR1wvkUqMkpJkmyrcoUrUH51VtsnTf1JOy1ysWrNC5Ce
	 OFpsnBJqtStJZlv5PwRoM1EH9tT3hU7sObKJQ8qXs5PYTiKMX+r92LXuc9WEdbIVH6VGo
	 4lxAQNCc26hTelwDoobKWtg69/y6JtJ0P5EfE5PGWhi0p8D4/7LMmXcfmaw2Kuq+T1138
	 9WedUL3Ek2fMHZiRwTihGq5EqIYtHChexdZljJWgiG9nhKeS0JlfxlFQxgVvPt7CSA76u
	 uw2msP1MXDDu2luCFGk7WVHR0U6b9hX0h7cyhbcoLTPoCpXlgZmAJboeyhMe3tDTb2g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797864370;
	bh=AFp3VXr5VR23vErXa7ITSirb9fUtNEDSzZHamO42hUA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=pC7V3YEzXm/Kkn1ZQudib6GALtrtQM1RnB9X602fENbL507OU9+lr+krn2wc8mNY7
	 66Ia1ETAqq02yeVDeeEEuHPXbaeRPKTaXNT3Ey+MBTytcBMXTOXhZ6AY6bW+eDQlAz
	 Xm9B4I1HTNgLtJ9U3fAWuJ5rgRiOJJldrWeaKiNN5uOVSh2gswr4tEDlPvJmYnrOY0
	 GAfTKOB0376O8gfKl3XIwI3KXJBsL7AgKsIt0YleKhzNTdU7Ofn9teaEUz7syDNEpe
	 AfS6kB05stNaftaDQQrV3tJTj2hOjWI0mX7K4dGcmvu+UNzSuFK8A73U0BGCOUyWb3
	 N3EL/KdSZy9Ng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5313C80CB6;
	Mon, 21 Dec 2026 14:46:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C54F225C
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:46:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AB35E40103
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:46:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uTsyNlOeelHT for <u-boot@lists.u-boot-project.org>;
 Mon, 21 Dec 2026 14:46:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 982AE4009B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=kIWOZhc3
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 982AE4009B
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 14:46:06 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so1996155e9.1
 for <u-boot@lists.u-boot-project.org>; Mon, 21 Dec 2026 06:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797864365; x=1798469165;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AFp3VXr5VR23vErXa7ITSirb9fUtNEDSzZHamO42hUA=;
 b=kIWOZhc3SKtpno0VaQtTV6x8cHLao9VLj+MBFbr8Nh/Fr8kWcbSn8SuJBJ855pwcWa
 8gCnwkRJwCJ7dUs8vyWgQd9/Lirl4cKTk7sMnNQgK8hx0uMX1MYkurxz7iuqHG1EerfP
 ojMZ9tnIjZQM6OWq3FCtlxeR+3QntQGGqXpHMN7bHlcQLk8z4IgwJwPOuoxBE0PDbw9R
 9XMT2Xojj7RBHPV1WEq3Pl50RjXRwwA4bDzSF84AseViUCFQrNsEms5h9Vu0BqUbFqxx
 B9TNE6IiwNUQdRYJBbGhe/e8oCWmln6/OqGPmNeJvP1Y7HI/ibVFuIIfedUxBvOV4cpL
 WOzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797864365; x=1798469165;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AFp3VXr5VR23vErXa7ITSirb9fUtNEDSzZHamO42hUA=;
 b=10rX1FOOZo6VSNUsJXN8r4aASpUIrzmupzXkR52eTli/VkC97btLuaVr1KSG2MM19M
 luVqz27TjogPQWHFSJhqtCeEn3ug7CYd4MyXh0rthzuZe7uGgRsltQKX4e6I7baIl8cu
 1Vhs7LCIc1MDS4ckTSXF3DzfJ1qLCR5ne7FNMCd6wjPq/IPS3rTAf5ZDX8G4J9dP/fa+
 G5MuCgrS4xM2NtiCm9z32qb/4qMu4FH1FgN4e/6PQUt07I0ki+rZqDpPE7Z2GvADE+iH
 wnNeq55OmPA9xeEfJDhXuZsBbDaAIeU9U6ceoSpCPePTFyvVs3v3SH8jRzSEi+Ra0vGx
 jwig==
X-Gm-Message-State: AB4q+uEDo9zIYVzio/UGMJ4IkwNe6TdKvUL9UX4QOZlXoMcryzOHu1Sj
 5lPYICZyfPWNkmqRez7KRvZS7t4O+Wb5LmPs+nU3qCrXJgIqwO7gB+BuvYyEvTzZYNs=
X-Gm-Gg: AZFdTZcBbOVCcwMLnBjnzU6vUSO1n3beZ1Dzj2pOU63CLXrh3N5/aKOZ3bqw5B4yWu9
 oAfE6PX50Xgn6YLKiUv0FwEljczN+QlJRWTQCk3muPBgJs5O5dXoakaOcHmFkcitZz/rwZchOix
 i84egWWLHSEkTITq5alux27hvS89YK8dOdVLUzJjj0UoET/F1FdTcwAvG+Ipt7aGTMoA+kINtVu
 InlV9dGrFaA6DFjiELyQ13NcJf/Buhd/vdjmk2pAyQupyvBdzrpxTHAlVBBymtkhacrlmJXtIhD
 bj44KKI9/rHslkWPjNJhR2B/ygYjeTmtNGwhzINzDWc/w5T6XxJWVlJESIUowUKX7r92bfx9kuc
 9PrTQNeeN7uEnD81jYprBTvAr0NpwNZ/sPSBwxmAgJeqN+OlKmYfoTIj/Bo9on76RD859zLigVf
 UcZCUOeVtPLH6v3MTO8ZY7d0W1shEWNdHJsqreUks6Zqvk2QExte6wWYMP2mGgkBmxqVYS+AtR0
 Sn+4I/mlBFYAncnFLQ4PNNj1SGJ+/PJcnKxnrMkTZ+c5qk1/aZAu5H418o7nZn0VU6TgocYeu72
 11nodTqgjNj6iri3EmGrodyOck89frLr5glpj+U5jYBWmA3+QcZWa8o2UJYSvSZTCv0DEVQ=
X-Received: by 2002:a05:600d:406e:b0:4bd:8327:c400 with SMTP id
 5b1f17b1804b1-4bdcce2e8b6mr4115995e9.9.1797864364374; 
 Mon, 21 Dec 2026 06:46:04 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee0f4612fsm18396160f8f.9.2026.12.21.06.46.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 06:46:04 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: u-boot@lists.u-boot-project.org, 
 Joshua Yeong <joshua.yeong@starfivetech.com>
Cc: trini@konsulko.com, bhupesh.linux@gmail.com, n-francis@ti.com
In-Reply-To: <20261217185153.973929-1-joshua.yeong@starfivetech.com>
References: <20261217185153.973929-1-joshua.yeong@starfivetech.com>
Subject: Re: (subset) [PATCH 0/3] scsi: ufs: Service cyclic tasks, and two
 cache fixes
Message-Id: <179786436386.2263870.10153901282940890876.b4-ty@b4>
Date: Mon, 21 Dec 2026 15:46:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Fri, 18 Dec 2026 02:51:50 +0800, Joshua Yeong wrote:
> Three fixes found while bringing up UFS on a host whose DMA is not
> cache coherent:
> 
> - Patch 1 services the cyclic tasks in the SCSI block loops, as the
>   MMC and SPI-NOR paths do, so a long transfer no longer starves the
>   watchdog.
> - Patch 2 bounces a buffer that is not cache-line aligned, instead of
>   letting the controller move the data to the wrong address.
> - Patch 3 flushes the whole descriptor of a WRITE DESCRIPTOR request.
>   Nothing sends one yet; "ufs: Descriptor writes and logical unit
>   configuration" is the first user.
> 
> [...]

Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-ufs (u-boot-ufs-next)

[2/3] ufs: Bounce buffers the controller cannot DMA to directly
      https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-ufs/-/commit/3085db958b23bc5489600b701c6d88573f2f7d1a
[3/3] ufs: Flush the whole descriptor of a WRITE DESCRIPTOR request
      https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-ufs/-/commit/3f43d3179d277751a3f10360eda6bffc3eac1617

-- 
Neil

