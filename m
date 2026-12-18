Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FC5E606A33F
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 09:48:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=bzT06jsi;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CWSjXlV3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6ADD940CF5;
	Fri, 18 Dec 2026 09:48:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C0uJajF_bFgq; Fri, 18 Dec 2026 09:48:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 811B741002
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797587290;
	b=B49K/HQPvz/lxLL5KdoGjlH7sDwSEL5c//5duPb9LeDPx3w/bya/dwfAp3+KSoy03VbG
	 iejn5+vfSghJxAxnscpwXvs/o888hK+pbkdrCSENB4vW9Rk/Vtygts/ieY28n945mNyqY
	 nh4EiQA09BepjLlBVko5RgTcM5STm4GSV8k7+FBXaR/9VKu/Io5+svj4G1MSTBIodcmXZ
	 3jH9xFnJmMpYj+lKV08C+HbUAG5zBXAp8pn5yBAWNFmSrd6sqaAs5tqXAqLTok0AtUlA+
	 1lv9DH5jqO0oZ2loqqawPBv2epq/uWOiCvoJAZpWFyZTCSCj6mSISPk4zpt7bCo4YaQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797587290;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=HAVusIRHulo+jziSPxksTCKhgPBk7yzEarVNSsSKXwY=;
	b=m+aCZbNv5WrZ0rx8li20r4pXk9zLPZFohCjKbkMo33ff6LKxrH1p3g67myu0Viisr9u4
	 Mh/6Cg2aI0gapwwRmj+ubyeP7I1RVYFFFw/9LfrFOPbSmsjGswXImgBvpfD7oNT44ptKg
	 6vfVDfn9PqzTEqt5tLXoQXvOVCdPhof4/xxrJZJSj2cIedtBqYzvrAbJXPlVgsaiLnMy7
	 gH96A5lJKzwi368/Biqu68XUefI9b9bIkXwU8U97jasMAUEeqp02V5fN/50Blww6rgWxd
	 c7jy4szmPxv1ADwAXA9+nFjls4VFCAflxEf92GrZ9ugCNKfRLJvWu0+Xe40Ua6x4cyw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797587290;
	bh=HAVusIRHulo+jziSPxksTCKhgPBk7yzEarVNSsSKXwY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bzT06jsig5DHKXqDdbLGFsWUEqX6RffQXWnvg9FskpCqhzlgXeZO7U9W9xISKw5L2
	 +C/UOpV35ZIM+79GyoGvSWggpOsFEENHm3SxG+v6Oi1i99PpbWzDZvultCSBnuDPeI
	 x+te6gvzPYJX07DmhZeO+BqPVrZSC3Hdj61ctz29a7LvjdS91PF0AYOzvC8njce+Zo
	 DeiVQYwUoKyGj2iOCrBvDFSOm3iIuDZQsaxWj8xeop2OaT2PUxopJHvJp7GipxwJw2
	 uBgaEXt422mBG2VInO/R6oPoC++jGtEAb23g/unJ4KCFVBfjUcfO3F+Kj7CP2go7VS
	 Csfaq5+Kzg22Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 811B741002;
	Fri, 18 Dec 2026 09:48:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CFAD0475
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:48:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AE7F740286
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:48:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qWaM8-FISicw for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 09:48:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B23C740128
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=clegoffic@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=CWSjXlV3
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B23C740128
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:47:59 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bc1c346855so16555625e9.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 01:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797587277; x=1798192077;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HAVusIRHulo+jziSPxksTCKhgPBk7yzEarVNSsSKXwY=;
 b=CWSjXlV3wuwSK6MdFujazck0m/wb7cXxC38/Zw6w0ENQMJhsXOjJX09tfrgYjxWlf3
 a8qygFDinBUUL78/2wpiru6Cw2ZIl+LYQqZbpApClCROZp5uSJScv+sCUklaXm3JGFQU
 Im9wXheUHS+K5PYpjNIgYVOAYIXecuG+EPt0MeoqZVpi4a3eT0Zyi1Ru0n8OnrIICNxV
 fcX09+VpUP9NH56BF3irDRFHhVwHx/C+7XS6NbtI2BmkT0UXyfZ/LDVB7d6DZiFeklyW
 yZ3F3a1tiFgmLntpqkjLuB8oKp7Tv3PhnIUMDC/1EaNFjzHDFOWERYH0P1ztDY1ulHMA
 0ynQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587277; x=1798192077;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HAVusIRHulo+jziSPxksTCKhgPBk7yzEarVNSsSKXwY=;
 b=h82N7dQUziIusHRyrSgB2qGAFv4VAHcEZldApJXANBK45w6fZx/oOttICzay36WjgH
 PmbPhlGqLBpwuO6ifvBHARgpmNwN3DcTI6P+ijbCCBAU3Uv7H8XzltbUpetZLBMktYmw
 Bpu/fEKhkGhudPZmoyuWlPXz1vF+DIPZdS5KAkpbYejqwIKUbxueAvsr23/epDkKDc3i
 7vvKCqs9wFKk8EqFngfHbD8yM8MZFzJZLWs5Nq3LFlRKPK0MxN4D0Y/y5ao34521INTT
 tpHJqfUmUhS782MPCHLtK+tIFm5GLA4DCjZ4ti9WqlysK9gtX3pD4cTf54OXklRJdmFs
 AuHw==
X-Gm-Message-State: AB4q+uH7n9p8sWrOpPTRMD+/m1G5hCd9sVh98VWwCNI/uJrMjI8GbnJy
 s9bGlIb+rDwtnkIlJVKxmruDxRsYs6aATE4o/Bpgs634PixuZ7/UhIivxAOoZjXTlBo=
X-Gm-Gg: AZFdTZchCmzoEtSSWd9U8KU4ZAHJIFnqDmZIe8ywRoPP2km7f9bVUYM3u6oWuW78RMS
 2UGpb0qQOjHBSF496HMCOfdw20DWFAjm0KvD6hIyw/ZhMpWEiV5ZcIfNF7UP/WkSHNGQV7qKzON
 Z23mh8nidXkzfYUpsf3Fm8v0Gd96tyH0aPJ89c9gV6TwhC8AjJ8HjDwoMpz4F+kezvncHKq3AEt
 JKq5BTg0XO7Q6y+pwwF/hHW3c76/OhTXfOMxcIINUK/jBvofMm2IKjAc2j9rfjL9zqDoO5bJHb0
 CZ5uEwwSZTL1+saHKq2ZIi50rbmP8nrMm5LS/2eAfe5/dynv2vbVrHGre8iyp2BZMJBhUvCWDwr
 Yj3cS150FKRPtVlpemNEq2tB3TTiNRDm2bucVH3eIQMD2JN7avpoPApVa8Qj8D4E0VAHcAORr05
 tdJs+tyXA/nARz96io4nUyz2S/OgDLw4nziWiNsqPkeP0QK5v8Db7HPWKXLUJb8l35bjyxdJHE8
 b2z5usBU7TB2rSzpigkjXTwPx26ngFtTCeO9SzPEnKsEBzR3BxYxiNKUq43WPqAWM8n8h8x+r7L
 bt7QzN4nZJyIDCGSFRs3mZQtHBtSEEQBTHpzUUdfFkIyCTmf72O84R+/qQGwH+Hqf4PIIb5qzKJ
 7mqg=
X-Received: by 2002:a05:600c:6209:b0:4bb:6a2d:b438 with SMTP id
 5b1f17b1804b1-4bd9dee265fmr83337375e9.0.1797587277503; 
 Fri, 18 Dec 2026 01:47:57 -0800 (PST)
Received: from localhost (82-67-228-18.subs.proxad.net. [82.67.228.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e600sm17372921f8f.13.2026.12.18.01.47.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 01:47:57 -0800 (PST)
From: =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>
Date: Fri, 18 Dec 2026 10:47:55 +0100
Subject: [PATCH v4 8/8] env: flash: Only mark a valid copy active in
 env_flash_load()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-clegoffic-env-flash-erase-v4-8-65d35a7f7e67@baylibre.com>
References: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
In-Reply-To: <20261218-clegoffic-env-flash-erase-v4-0-65d35a7f7e67@baylibre.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jerome Forissier <jerome.forissier@arm.com>, 
 Johan Jonker <jbx6244@gmail.com>, Bradley Morgan <bradley.morgan@linux.dev>, 
 =?utf-8?q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
 Weijie Gao <weijie.gao@mediatek.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Fiona Klute <fiona.klute@gmx.de>
X-Mailer: b4 0.17-dev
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

After an env erase, or on a blank flash, both copies are blank, but
env_flash_load() still writes the active flag into the current one and
warns that it recovered the environment.
Check its CRC first, as it is done for the obsolete flag.

Boot after an env erase, before this patch:

  Loading Environment from Flash.... done
  Un-Protected 1 sectors
  . done
  Protected 1 sectors
  *** Warning - some problems detected reading environment; recovered successfully

  *** Warning - bad CRC, using default environment

After:

  Loading Environment from Flash...*** Warning - bad CRC, using default environment

Signed-off-by: Clément Le Goffic <clegoffic@baylibre.com>
---
 env/flash.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/env/flash.c b/env/flash.c
index cd5474acddf5..db6af4b9d76e 100644
--- a/env/flash.c
+++ b/env/flash.c
@@ -325,7 +325,8 @@ static int env_flash_load(void)
 	}
 
 	if (flash_addr->flags != ENV_REDUND_ACTIVE &&
-	    (flash_addr->flags & ENV_REDUND_ACTIVE) == ENV_REDUND_ACTIVE) {
+	    (flash_addr->flags & ENV_REDUND_ACTIVE) == ENV_REDUND_ACTIVE &&
+	    crc32(0, flash_addr->data, ENV_SIZE) == flash_addr->crc) {
 		gd->env_valid = ENV_REDUND;
 		env_flash_set_flag(flash_addr, ENV_REDUND_ACTIVE);
 	}

-- 
2.56.1

