Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E384A606A31A
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 18:20:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=HBDfRyZE;
	dkim=pass (2048-bit key) header.d=osyx-tech.20260707.gappssmtp.com header.i=@osyx-tech.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gopIJWl1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5753440CC6;
	Thu, 10 Dec 2026 18:20:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iPbkjoijB7fm; Thu, 10 Dec 2026 18:20:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5B27340CC2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796926827;
	b=JtRHKfsjmJJsjXvbNv8HNuSeTDV1qJgc21xFTDOr4Zqj38aKPr9kdJreQiWMts2dPSNK
	 FSZq1F8kb+YMdQin1wR2hd5QXgKYZjoyrKXYhzpFr2MW3MUGkCrH2na8W1ByDPnxG0rtR
	 AbRNaJ0phIaZ+mrwD8o1E2f5GUij0wIdfHdqc509s5tncBJ2CShXOuXsSPHJi+QLiBwuN
	 EgwkEayTudUCsype65AR5Se0eidvKsOaCYp+n4YKKGoBjJmTUNmy+j95yw4rmVF1Mt1+B
	 1srr6RRAB/FQo/8SzDzriEfW2NkLZJ2b7dEgPmIh1ah2UWidpih06BtQ6TnBK6H4mNQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796926827;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=HMaJk6X0TsSYGMP9bvL/5mpkRnHqtgHvcR2aVv6SkLQ=;
	b=BHRKEIAcrNN/LpzzDJCp2ou9K1B+OjsvFhmJ+NcTQXnCTtOQu4LUorHTg6B7fA9kUMbn
	 KEr47zlhEjQmRiZTzhBeIFa+Iisdqq2hzKtqbK2huPVxhb7L/bxHus6Z+Gnk8bHSMHZG4
	 N11S/gmZKo7XffRLDVeaUn4S6lVSTipnx9s3XqfVsSTilxAUmY9SPzxrcEznxDJ79lw63
	 WD3S77u6P/RbChl81nj+0V5nDvSciT9ofXkmKqJVDsCeGVODp0/3fVs1Yn6NA/AgeukHP
	 +ZWfLBZBq5mVzFqTfHjRhKW3H+VmVBhbVh8T9nQ/Sti6QvVDp93mx0anKzHCNxbwgXQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796926827;
	bh=HMaJk6X0TsSYGMP9bvL/5mpkRnHqtgHvcR2aVv6SkLQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HBDfRyZEoJs/vvVNr0rGgs0RJRzglmNfvRL7zbEkvrwwOgKAJOzL0XczGfuQk7cMO
	 KcfBTTFsZvhrmkyuQ/w/yK70VB0wdeTkTa2Wt0aXxTRqLPVDGGeTuZ1tMu0kB7FvNe
	 lTad8TqS5vKs8Tgu7UoCJVax3LStN+yhTrM4E98X1eoqtYPghADtXoL+XwAotlF2Xn
	 ege/9uCh7j7E35wxf996u/o5vpDEKAhu14kfboUC+PNJGfGwMijXacONbfMZYNQYPi
	 Q/FahxpTV5dHLNlgAhgZcRntx+n2CEoXInvXhaPBD/o1lYH8vQIulxyEsjspfNdNbh
	 kqcSgpcLhZ9oQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5B27340CC2;
	Thu, 10 Dec 2026 18:20:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 81A8536A
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 17:12:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7317F400E3
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 17:12:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4dFPdIgCXWWr for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 17:12:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8DB57400D8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=jpeixoto@osyx.tech; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=osyx.tech
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=osyx-tech.20260707.gappssmtp.com
 header.i=@osyx-tech.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=gopIJWl1
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8DB57400D8
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 17:12:40 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so307575e9.2
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=osyx-tech.20260707.gappssmtp.com; s=20260707; t=1796922758; x=1797527558;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HMaJk6X0TsSYGMP9bvL/5mpkRnHqtgHvcR2aVv6SkLQ=;
 b=gopIJWl1vG8lUv3Kw6vtEqGTWbp1QnH6doRZqwjec1w9suL3sJ6QnqZLyWEbe1ktIT
 0FZEv0VI7NV1Je3u0Jwh0pJz7wX8iNMMPtS1mGu57MjUPncR+xe0giFRMWE5LSkzFkK4
 iN1CdnRhxxtQZoEkMMvYFYpZTCk+LBqW4KPW+iB83AjQ782dUZGpSquD60mZ1msMTute
 jbMxoZYAMtsQubQjR9SGkhOw0xoYPFHrbXTVr/x1g/hZzXVvtbU31q5mlAMtSEJyBQ2Y
 bmIvr8BW5fW8H9GAPUbuCsMdG1O11Q7A4bJLg+EocT05wtb1gOI+HnDxOBu5xJx+RFFF
 32yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796922758; x=1797527558;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HMaJk6X0TsSYGMP9bvL/5mpkRnHqtgHvcR2aVv6SkLQ=;
 b=ANXaBFAtVcuS2YFqZcCYnSVeqPN9hW8yJBQpAqcc2U9ADR3mYLTNnHtteIy/qDQs3d
 c+2Oxj5KAWBA1C2fYCbQ94A4Dz8L63fXN4Mi1YjmbnBiu6sW1Xq6pAK49XLzyzEpW9Or
 HaU9OwhltveeEsto/mIGHJcfHp/bxewZIy1PUnRbvU1Pf1f058YF4VKJdzfqhhEvHbYx
 ID11XblZ3tM07RfWNnt9CmlaMyYgK/mCoingAGMHyj3c0nq6DSdIwA9UvKKB1uPNQ+nx
 jZAvVBDJo6QQ4YgbtpqXhLBrods/v5FdrCeqP9DMji0VsuMtSdY7jjPj2OH1Hgdu/tPt
 04Qw==
X-Forwarded-Encrypted: i=1;
 AL+hErH1gLMgIhaSsdAprRCcrZPDyHEGHrXN7Y1P2RPi5OgMCzxfjmOmKf4ZwQxfrbEL5DlMEeU0fBU=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z+rx8KHUJkbAo+iC2dauUFddwNEHwdOjJjCSAsoGYScWkkddYpk
 qvxQp6dbfFWoCGBH3XTxoJugnoo2uq9IjQp6pHlqiAZe1CSHoBSv3ooI3L5WDtr0IDgAgX7jn/z
 Pt774djnL
X-Gm-Gg: AZFdTZdZPrCrGFryndfgrvfUwcTFQKoEmFqOjZydTbi9dcEgOCFLUy27X31e1j2uqrv
 Tt/iqCelm6HFeU5n2opFKB+1SqK3B8vZAafCh7OjhFwAZzKuD12yRHpd8bkAlFcJBekBWOuVyFu
 z3tJbctt4FKoNJv+KN/JATO1uzJ8Tkoc6M8/s1CdUdv5g1aYlYj2VyZZSptVbCyU6kVede29t5W
 ied6wXSghpNiZPhPBiawTTtxdwCsbQc/BJbpWWaeodXHcBrEAuEggwN48aPTt2h7r55wTU05/mM
 E0ELYkfmpE4kPYBwl9JR79t6rY1vUqIzEnOZN+ohtyiqt8DgaksLIWU3ENPdDkF1a6yJD9G2Ng6
 9i2D86Nvos+YxgAi8pnU05a9mey8NeIGVywB1KA5wDYYVZUe8FxjiuDsAA67//psHlBVwauzoFd
 JV5ZGa9ynopfj1xykiRDf5TZnPVgivxyfdJ+/ySIMZqIuw5hTOfTHl/hWeOFYccamWV4XSrBZpX
 bwR2E5ZY8BQgrRM2mSPWMYCu99rZXUMQqN1lZiFJrITc/iqJ1Wh0q7GMkVrWvRc4OsipIGxnKg7
 gRdhRuzmA/Mh5ywL1zZpBbQzdPGbOvOw
X-Received: by 2002:a05:600c:493:b0:4bc:1aec:986d with SMTP id
 5b1f17b1804b1-4bc1aec9a37mr40854675e9.7.1796922758334; 
 Thu, 10 Dec 2026 09:12:38 -0800 (PST)
Received: from jp-linux.Home ([2001:8a0:f59c:a900:f09f:6139:2ae:8d0d])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0291f1608sm14614561f8f.40.2026.12.10.09.12.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 09:12:37 -0800 (PST)
From: =?utf-8?q?Jo=C3=A3o_Peixoto?= <jpeixoto@osyx.tech>
Date: Thu, 10 Dec 2026 17:11:51 +0000
Subject: [PATCH v2 2/2] avb: bounce buffers that are not aligned to
 ARCH_DMA_MINALIGN
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-android-dma-align-v2-2-dc68c1d9f974@gmail.com>
References: <20261210-android-dma-align-v2-0-dc68c1d9f974@gmail.com>
In-Reply-To: <20261210-android-dma-align-v2-0-dc68c1d9f974@gmail.com>
To: Guillaume La Roque <glaroque@baylibre.com>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Julien Masson <jmasson@baylibre.com>, u-boot@lists.u-boot-project.org, 
 Igor Opaniuk <igor.opaniuk@gmail.com>
Cc: Tom Rini <trini@konsulko.com>, 
 Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>, 
 Shahriyar Jalayeri <shahriyar@byteray.co.uk>, 
 Jan Kehren <jan.kehren@emteria.com>, 
 =?utf-8?q?Jo=C3=A3o_Peixoto?= <joaopeixotooficial@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1114;
 i=joaopeixotooficial@gmail.com; h=from:subject:message-id;
 bh=SiRKYIKtJQ5q/bCMiYmQYk39twHsfII8KeXa7xRqVkw=;
 b=owEB7QES/pANAwAKAWwUoQNh0fi4AcsmYgBrGt2BcBvsUsomOWvOag/F+WIw7Psh7Edn8/AoD
 +x+vVFpj0CJAbMEAAEKAB0WIQR3celkhBiXawyoPAhsFKEDYdH4uAUCaxrdgQAKCRBsFKEDYdH4
 uC3lC/9F4QarX5YiSuZsWQA3OMhlfxSC4GNylMNe9QaRp5UwCBGOglKlsMBmcyU6MPjGAmIVaQq
 OG8wIi+BJwnlGI2IUiTunJMUGcHCYMsyxTSKrgZwndY73BmEnBffhJsHvAmpQIlbU8Lcr+0b86G
 KmQSWjLiiZiZRfkv71tkCc7IxSMf2h+5bd4rm4A1iYvrLSNwVT69G+f1YqaJKfqrpCjEeQqnPCF
 uLgheXi9mcGfAJlc5S+0gE7BFLCpxz4x23uAVnECizzqtJKTCa2J7XThN2l67Wzf+cPJlvGc8Sk
 JhToriril5Yk+WH4jrdXISNqnUy+sb7/d0gawTrcdZ24hCgz8yfhqXVMfYnjW7vKF1RRuYFiiMQ
 ZrGUsQ8ogm2dcd1OCqjC3wxmoAXFcLkzCpO67+dEYfd32uKe5JePoSsJa6YNaIAeLRRH8fBtSt3
 bdo6bPVD7J5ab1T3DyFGzy11z7niW0BCHJtU/HZA4+ipAuqQrO0MPhKNfBj/L7t3wDSFA=
X-Developer-Key: i=joaopeixotooficial@gmail.com; a=openpgp;
 fpr=7771E9648418976B0CA83C086C14A10361D1F8B8
X-Mailman-Approved-At: Thu, 10 Dec 2026 18:20:24 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: João Peixoto <joaopeixotooficial@gmail.com>

avb_blk_read_and_flush() and avb_blk_write() pass the caller's buffer
straight to the block layer if it is 8-byte aligned. Buffers from
avb_malloc() pass that check but share a cache line with the malloc()
chunk header, which DMA into them can corrupt.

Set ALLOWED_BUF_ALIGN to ARCH_DMA_MINALIGN so that such buffers are
bounced instead. Found by code inspection.

Fixes: 3af30e4443aa ("avb2.0: implement AVB ops")
Signed-off-by: João Peixoto <joaopeixotooficial@gmail.com>
---
 include/avb_verify.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/avb_verify.h b/include/avb_verify.h
index 2b5b24958ae..e32e0098f27 100644
--- a/include/avb_verify.h
+++ b/include/avb_verify.h
@@ -10,11 +10,12 @@
 #include <blk.h>
 #include <mapmem.h>
 #include <part.h>
+#include <asm/cache.h>
 
 #define AVB_MAX_ARGS			1024
 #define VERITY_TABLE_OPT_RESTART	"restart_on_corruption"
 #define VERITY_TABLE_OPT_LOGGING	"ignore_corruption"
-#define ALLOWED_BUF_ALIGN		8
+#define ALLOWED_BUF_ALIGN		ARCH_DMA_MINALIGN
 
 enum avb_boot_state {
 	AVB_GREEN,

-- 
2.53.0

