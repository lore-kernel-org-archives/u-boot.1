Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941BB606A31D
	for <u-boot@archiver.kernel.org>; Mon, 14 Dec 2026 16:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=n9Ijf2U/;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UKOd1BZc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6CC1C80D3E;
	Mon, 14 Dec 2026 16:04:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mROKz6GS1n7g; Mon, 14 Dec 2026 16:04:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BA10F80D47
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797264248;
	b=SZM9Q6Bt/hZfBZ4rnBN/E7vxJ6aWZ4rTBbo/01o0O1YYAU2in8oQwsufbILnb7fWqUmX
	 BDl527xaSHJSF/bqmel/XNz7wAdCTCiSJhV65cOLjDlKibRe57koGtr5qp/EoraGxaH6R
	 xlxwWL7L+SDuRvXzLEQ14DqxWGpoGZtiNPFY6L6y9TbGIMhN1gNuiTXBxOaq23nPhr5Dn
	 fEj38hRIFTj3ev57AM5o5fNBw91DB5VPeUQnjQ1SO8XGRpta+kFaPtlDGgzfucsiPnvUr
	 SgJqxFqmFTMryaIuXfwtd7UVrkjdpDMbEXq4MtTzjL8rlefkgri5y+bMDoH98LTG+QA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797264248;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=+22ftEbjHJo+6njVBfJj1WOvMp/Cj4H6digAOiTqTPw=;
	b=YttmY2Y0xIqtFbwSqQFNeZIlONHJIS6laZ7UyftjYc5UjqqBMSoi7jur1NyfZB4HNl6z
	 jiEAeeT4hOfJpOmozv8/BA5f0EmA65AOOM4p0PZSj+5TGe3fJbBl6+z+4rRPFVT+cf8CK
	 LVxh3KbQApGMn25TIeVysVTDuD330VNK6uhDebm2G5PqZd0p3jzEOL0s5bPoggSgWT2zp
	 AuI+FlorHlWZ04wR/wWtcHtjsd+pNQ1XP9h0IEm8eFMim7fFKU5FY5HSmPyqRYKA0cmEO
	 aZY24ELrNUjf7gGXH721rXWB3OnsjGF7mDXbmWo4l+LY2V07b7JiXeCCK/JKw/0Wbaw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797264248;
	bh=+22ftEbjHJo+6njVBfJj1WOvMp/Cj4H6digAOiTqTPw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n9Ijf2U//xX8fu+PQFLr979rtVIwLQHVCWPRvXYJ5sDzlwdfgqBk2tv0h9rmgG2ai
	 8zm+F/NBVbB3thYkoQKIvhXDij3dZj9xJ2XfIVFn6Mtd0FtnXdinQabP3s2KOxyl5w
	 xi7aP710m2l2qMTZsV1SbohLXqzdapkeb9QZuOz1WJ/z4dcf9Jaw/bGtrussVIcutw
	 DaPjTL32ka2koW0LQQKlBQl92X435/OTk+gzSIx2maESB68WmaZmwSAK/kAYSrNOl9
	 gHCJCYFmXnpboszkzIJPlnUNYX7Wc3DxEMK7OyaDaaTieAblymzRBYQk6rTKR5GlqI
	 0NGvQzC5PgNyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BA10F80D47;
	Mon, 14 Dec 2026 16:04:08 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D744C372
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BCF6A400AF
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U9ImcTHzOB76 for <u-boot@lists.u-boot-project.org>;
 Mon, 14 Dec 2026 16:04:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BA71A4008C
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=jstephan@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=UKOd1BZc
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BA71A4008C
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 16:04:04 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so2208607f8f.3
 for <u-boot@lists.u-boot-project.org>; Mon, 14 Dec 2026 08:04:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797264243; x=1797869043;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+22ftEbjHJo+6njVBfJj1WOvMp/Cj4H6digAOiTqTPw=;
 b=UKOd1BZcAPtonCiHG+VtWg1/HMHzUBFR8504naFWjYO5fIWLVzQrgF2JvVkCGpwFoF
 UsRPYMsrZH1ymLcZg7yYtqYq3XzeKBou1UQT0ZuMPfYdl4YqBknxx1cEmccmRsXTFtNp
 jdWejYzzoXLZiXcn2Z89xCPoF23JXFKWf9uaNYhd7vrgMokK+2iFylxi1U9PLqhiJhJz
 tio6KxuwkdoZusSXqUooZhKnhB3DxmprHzSbU5TX9aMlsTVhUUJ0wDqkH/ylG/wc4G2t
 9iHQsw1788h+Q9gk08pZcyYxHFDwpEqZLXnor9pg5FypMXNLTId3mSVDNpz4Xc8v9jxw
 Anqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797264243; x=1797869043;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+22ftEbjHJo+6njVBfJj1WOvMp/Cj4H6digAOiTqTPw=;
 b=L5DpwG6TSCAiq3aZf6oySepX2kCpD1Z4/az9sUdXmM4qr+jryFN4uoH5exgaCOfEvm
 ZIm5JoNiqKKE7E7/3xc42fal3DbgfB6IR/4dlnpyF8rMW/LvzooH7IH0qU1Wqyk8KIGI
 PqRhZigKrTLLEMxGciefFgXnI0sjc5H+c2RjZDniyXJVIytnFN20BXipzuhm65Nh3qsH
 D8hX8E9GXoNzzUEOumkicTtkJddy85wbLyfc3qJJJg+Gkz1OCrmIyTZ8hhY2hGC7a519
 rcXbzLYCbAjfIUTuxMBOJhHfhLyDx/KwAWGacPCUbOMRgz4QcFYopLnuHqFxtzmZNhO1
 eHLw==
X-Gm-Message-State: AB4q+uH1tCLcrlZtCb3+OaKJXl8/reSasdVpwc7bDCsMNNmTZv/wjZrQ
 8/kZOaPUH9lDjFAcWnuMSvmeVutREk7Qeaj2bbOKcw++1+Slx4h1WMqwZUudTf7cD6w=
X-Gm-Gg: AZFdTZcLEuJ7dJpU+44epMqZVu4Nry7CNhLFuqVlMMbzftBCvm4oPKxTH0Kpd1g4htP
 UOoXtSUqZ4NQWPLsMCMyIIb0UGBsqt9lzbKPmm1HKOvAYPFf+hsxYKAQIazBq845ABxhgSuTK4e
 6OeR7dRFbUGjWshCuU497ZHVHODhVJ2y6GIc0pyIjTOoIlxJc2vJkYOcmPHaZbq/M2OG32Aq50/
 ySm6VdcqDC+pHtnuq3QCf6cnnyHVfLxLeAHT6pBY+B31mCIZrtRWRodr1Y020Zr0/Y2/+yyTJrH
 K1U1u9+TNYH6VincnFoimKPdC3+Rnn1QIMw18v2B5wfVQIL8i2DlyDLjsq6Por4S6A/sfVWUNE2
 WpgUQtAEYPRdJU8lCnsi8eEchhdtCWHsOMQKWlg5QSZyv4uZswmburFhcr5mHpYjsMudg3M/A6B
 PRSjcSHfNLYWkKADZ1LLejOEtsbiF7bp0L7kQbR7CC/xGk8yKU+2SQN2iTcG6Le5WKnSCdKBGEi
 HAJvA7lnqkah/nMr3ZJeXUZXJTu5s1YtxidKvZtG73kemBJyqRdPqf7e9wHl0iL0ZDLVEMeJ1pJ
 AX4dzOOeL8zvOryRPoJmNgq54QdXzySXsvtqOMdDs7vfSUTUptOqjea8hNdBHo43MYHdZXH6iND
 9n7Ib5dDOagjRrGbh0sy+s/OdFqWOtMgLrn5IFk8FAg1Bwqqb8D2L/Zuj2Qd0x7u0kP2TM59dB2
 JwtSjPHosfaA==
X-Received: by 2002:a5d:5d0c:0:b0:4a8:b60c:e129 with SMTP id
 ffacd0b85a97d-4e55a8ce71amr11356880f8f.11.1797264242523; 
 Mon, 14 Dec 2026 08:04:02 -0800 (PST)
Received: from [192.168.1.100]
 (2a02-8434-7c41-c701-8278-849f-666b-c282.rev.sfr.net.
 [2a02:8434:7c41:c701:8278:849f:666b:c282])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c6d9477sm10917815f8f.28.2026.12.14.08.04.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 08:04:02 -0800 (PST)
From: Julien Stephan <jstephan@baylibre.com>
Date: Mon, 14 Dec 2026 17:04:31 +0100
Subject: [PATCH v2 1/7] scripts: kernel-doc: fix precedence of negated
 pattern match
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-fix-doc-building-v2-1-6c7ed0f476f6@baylibre.com>
References: <20261214-fix-doc-building-v2-0-6c7ed0f476f6@baylibre.com>
In-Reply-To: <20261214-fix-doc-building-v2-0-6c7ed0f476f6@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Julien Stephan <jstephan@baylibre.com>
X-Mailer: b4 0.16.0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Recent Perl versions warn when running kernel-doc:

  Possible precedence problem between ! and pattern match (m//) at
  ./scripts/kernel-doc line 1599.

'!' binds tighter than '=~', so the condition matches the regex against
the negated (empty) string and is always false. Use '!~' as intended.

There is no functional change: when the branch was skipped, $param was
already "...".

Signed-off-by: Julien Stephan <jstephan@baylibre.com>
---
 scripts/kernel-doc | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/kernel-doc b/scripts/kernel-doc
index 6dda8cb51f2..fae997a9a27 100755
--- a/scripts/kernel-doc
+++ b/scripts/kernel-doc
@@ -1596,7 +1596,7 @@ sub push_parameter($$$$$) {
 
 	if ($type eq "" && $param =~ /\.\.\.$/)
 	{
-	    if (!$param =~ /\w\.\.\.$/) {
+	    if ($param !~ /\w\.\.\.$/) {
 	      # handles unnamed variable parameters
 	      $param = "...";
 	    }

-- 
2.56.1

