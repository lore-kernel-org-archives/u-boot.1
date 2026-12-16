Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F263B606A320
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 16:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ibLcWQn9;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=QZc1keXw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CF8A182156;
	Wed, 16 Dec 2026 16:00:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n9lpyUe8QgzK; Wed, 16 Dec 2026 16:00:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3C3FA8215C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797436827;
	b=PefeXEGbFyiDn72IspfxrL1EdMbuARUTVEwNNf127sQf1MLn+ocAi2Z6SSuE8VoatgZB
	 snlofDhUawVghs4edZJa0XiKClzPoLWnqc9l+Iv4WPRW/CuJRsul6C0AXSVXD1z6EmuOV
	 gVx5t4L1tRsfyuGs7SYw86L0chpbOgWTAjA/FY3YjBQ7uCrzPnUuaZPfWqDV+uzXYdo2g
	 DDpL+Z1WqZCltL+qCyUm4gESXgJMM7BFxvkJlpeag9uMJfsl26aS8jUqKzBMeHK4pPcHh
	 vhS1vrA5ViwiITeHchxaCDS41QdbNRPbpf0Pibf9mnqerCZ5cCoKAQNtm4ky3g34JRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436827;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=Is21HFl5NHbN8tQKdEjTeyxro2Gd23liCGQ41Xy6bGA=;
	b=cx1oxrOJelyL6ea0/bbNfqTMzfYs50zIn69DGMVKeMshwFFg01+QZqVoVehcEfBkX6yA
	 r+Hyfp4zYInLYk9uWvp2En62loPNRq1POCe5UOScFRNmfxb1SJCV6P2LrzAFmoo77qWd3
	 Cwz4OXoWEi+k8MeapXIP/7GfeFJt6rsOdKTZHuHqP1PO/i65+KzJjdEO/WUli9pJeETWd
	 WQY6Q0vwU57HdD0Bo3qmFepoAuIKY2WiWouXnZ15yMvYFiwcfsOHKNxOy2Fp8ylmKBEyB
	 BYfy57N/XCb+H+4Yli85KGKoHsIiR6AZffrVJ6O9Y1T8qsTVmmzkIGFIB+A+WR2ceog==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797436827;
	bh=Is21HFl5NHbN8tQKdEjTeyxro2Gd23liCGQ41Xy6bGA=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ibLcWQn9m81q91l3dtFwKGSo8yfIj0wt/IDiFqvQZbFsFJuIQc/0PorWliiWfYbks
	 id4DsZi70UOsxsr/pZ2H776LRhoyZ80fM0B4VdeNSWJ44Bib5elwBqIhPLRLyMEudt
	 YiSz3a/znh+MPvMSo4yZsEV40MMz2OZ+VIaYOf2dRYjwBip/wds6f571mElQT3BLtL
	 wrEFLDLnCez9zbf+M1uGBzyUZxquzKfXIruYHsMCdAtG/O4tNLfnAn05ntYx7CjSov
	 YXMqD/ckRce76T5qk6zP7cnpZrBti26mJkhLmW02UiY8vxtNYYwD6Bh7+QctVSOEqk
	 UFaDNZvv9WM0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3C3FA8215C;
	Wed, 16 Dec 2026 16:00:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D66A4372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:00:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BC19240C26
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:00:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2rKmOk3WvR8B for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 16:00:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DB66740BF7
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::233"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::233; helo=mail-oi1-x233.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=QZc1keXw
Received: from mail-oi1-x233.google.com (mail-oi1-x233.google.com
 [IPv6:2607:f8b0:4864:20::233])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DB66740BF7
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:00:18 +0000 (UTC)
Received: by mail-oi1-x233.google.com with SMTP id
 5614622812f47-57297329b3eso1205580b6e.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:00:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797436817; x=1798041617;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Is21HFl5NHbN8tQKdEjTeyxro2Gd23liCGQ41Xy6bGA=;
 b=QZc1keXwiE5M/K3Pu0t/mmRKEDUAYuZWkNoU54B9CqKrVLb6USKbVmH2DLoABY9Ece
 yOaMFIJBLnMCdAVk2rhQ/LW1my/8g+0u6470aN0p9Jh6TdeNG/KyqXCuogMNl33MDV4Q
 egOKeI+rORVPdbSmgSPH1uAP5bl73/qvH5tNQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797436817; x=1798041617;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Is21HFl5NHbN8tQKdEjTeyxro2Gd23liCGQ41Xy6bGA=;
 b=ISpvUm8AMVJSNpd3hss4S/m2+3ZzW34BdCHfEGD1OVVXu5QYRwc7FBLk+7X1TpVT7N
 K0wKn5/To0D/mBRRfFa+fZWRowIIoF39QnC62xtChigQtB/J44Mwt+BnGtO2Wmmz3dzc
 Cm4s2TdqwNwMDwNnGiEnQMSG4Z4bHcJN0lvkOXjcIDQzhakvuRy5p6WTlziEEJrxPDeC
 BEoTh/p2QHWkn+lrlKPl465G08EmnjSZnsZ/muQyVWLiySrf/Jg3VQrhGaaxEJaEMjyN
 XfGjrWhx15mrYGoPk1EKcv9fv1mjj/oFpzJLcqfRWHbNnv+DkkYaG3TFWxTEZTL5bqTc
 2Rkg==
X-Gm-Message-State: AB4q+uFT3B+aN94yyDNIiSKK/1ddaHMEFZMvC0tTApC0zFQtVapxj8cx
 7BTIasQnZIBRygFYIZ0GAn+/IBbSJ9BJ4phnY7jhHHxUXYfjbbbyHbwOA1tYLmvzQn0=
X-Gm-Gg: AZFdTZe6kDRafAhfJ3mttqIDc1F6xuXxC4G0ktzj4+6HvmphsvafGVBZ8BdHuYp+KrY
 7oxGD130UxU/lNwuN5+DkV5Yudm93K6D6vzDN+eap7G2nev0IiDsjoWpi9tuQPJu/0BGORJLrp8
 m/pnBknSqaok6waQHnMmlilwZt0AGhD0d4oYAHytAUZUSElOPTco1qq3ITmCz5Axkbnk5fAW0at
 mkEtyxlLQN40TL6jzmGJt6cfooLbjAv7ys95AwxICHJ1RVmOIvB2w93/WtQNuOgrdbY4g65KKPh
 JyVD33lAuVuDEAohk+BRS+PH60UiTtsi8OCLvDpgMmYsYdWdwev5zS+wgwG0Li72vNMD+uhgD5A
 DxMLm36w+A8VVltxzrONiKCp84UX/B3A96qWDwYb/+3Eaz8kkTszFvEzfWFUpzs+Ss7SJmbwAAs
 BLMYcYRijAhUwiasA4OVo50YEjVAkSVg/ZDqS7aHL6XLeGiOnalvy6/gUidvcGmp3LCPXeXmecR
 k8kVBundPIdNcoB+i/v/sO+K7QwmRXcQOa0RV7w6KtdQgUbh2CtBTstkJ6z7RpmnqcWggDyj0D/
 ii9LW+sIaTTysCnnbKrFAP47UwQd/A9OGb6PukmtBK0Yrdb2kN/OHgssXnzFD0sstj5aCfCVwcX
 Xb/OXDSSnQknTokH59o7ln93BhIqzXf69SrMvGDeGKAWMgEg5k/07yjGM06wlnR+438wowKq4Kl
 anXRbqxicTUoCjJvinRvDqCIjjMgcyfkvhw2FhkB4UNlBWihfqKFsAPbfieEla4Ryg6CWiJrUS
X-Received: by 2002:a05:6808:5142:b0:580:4e95:e935 with SMTP id
 5614622812f47-58242622fb9mr2081120b6e.36.1797436817276; 
 Wed, 16 Dec 2026 08:00:17 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506bc013686sm5122133fac.11.2026.12.16.08.00.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 08:00:17 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Ssunk <ssunkkan@gmail.com>
Cc: vigneshr@ti.com, takahiro.kuwano@infineon.com, vjardin@free.fr, 
 Jacky_guo@xmcwh.com, hs@nabladev.com
In-Reply-To: <20261125111352.1861-1-ssunkkan@gmail.com>
References: <20261124123624.471-1-ssunkkan@gmail.com>
 <20261125111352.1861-1-ssunkkan@gmail.com>
Subject: Re: [PATCH v2] mtd: spi-nor: Update XM25QU512C to XM25QU512D
Message-Id: <179743681649.849810.16305420762376237549.b4-ty@konsulko.com>
Date: Wed, 16 Dec 2026 10:00:16 -0600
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

On Wed, 25 Nov 2026 19:13:51 +0800, Ssunk wrote:

> The XM25QU512C has been discontinued by XMC and replaced by
> XM25QU512D. Both parts share the same JEDEC ID (0x204120)
> and are compatible with the existing SPI NOR configuration.
> 
> Update the flash name to reflect the part currently in
> production.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] mtd: spi-nor: Update XM25QU512C to XM25QU512D
      commit: e1243ca2ca3869662974f1076903b509f35ce254
-- 
Tom


