Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98FEE606A31F
	for <u-boot@archiver.kernel.org>; Tue, 29 Dec 2026 23:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zhlbc4Dd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IshRX3pK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 69CDC8053A;
	Tue, 29 Dec 2026 23:39:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rs70ci3D3kGl; Tue, 29 Dec 2026 23:39:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B453C8073B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798587591;
	b=dZwqW1rORBnLn9LmZm7Y8CjyCA3S5rNucwx6n+AnUbqn0bNKICGvYx2101Q7OpXXjcyw
	 6ojsmI1fyawUzKdP5rv+91fhyH1/dn5mLbHhNg81V7SPjdAjUlzk7qUAlNxaJRtkGFwZR
	 etsVIxBCRvFR3qiQB9nnpJL9baGI0N2HigO+NVs3Ps0Pkkt1nSAJoweuHvyIA8TdlBZwh
	 hACh4ksgcNUkiGY4oV0/9dMyvLB8RzwOzoW41AEdpo2YPOPNZJCkwZFdGggrqwzlPczfs
	 ZMTaFlAu4YZz39SACKP7MAPDjlQ1VmWLNVOzdGPhz6Nsv5+ktVzHPn6hVAkFpR3/obQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798587591;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=oXE+GSnYGgdUuXVHcqK4/JoB5c0uS1VpAmSyRDhDfrE=;
	b=Wq7By7EAGonjd7LUDe85/GKV5jE50bsiLim30WA2SiPDwUVNEp4xfvQD4isf5xQ2tksn
	 HaosAF4D1r+hQfCaMzauJfUEQ1t6zvROjY8ZJ4FVXIJDaZx6vmI8pJhEY+ht/1XOjvQQs
	 50Hs4UV3w8uDw1ZhO62JJH2XUGNiJp7d+WHlFr0tOIIrxqV/8HFng2mPO7bbfoTv/IH3Z
	 HdtyWEHKzy5C7HnYcIXiZTp/1LNopWcz09/3ZP0dV0EQSmdsnxu2jg8NlLvbtZIVriPiO
	 nprxe4MePoZxs7hY9/+rW6vB0Y7t18oGHmXCryPavIEZc87Lymk3qK2v1XmyApWfaMw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798587591;
	bh=oXE+GSnYGgdUuXVHcqK4/JoB5c0uS1VpAmSyRDhDfrE=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=zhlbc4DdtZTPU7SifqXHYZ+YOgvDuyGOgmY/9yIG9zihsV3Ud7REEJgX2huFJZ2NB
	 lkazRtD2tDSfqFL5EJNGDUIVv2C4l8dzYkO8TzFPpA/XxvO/Nv3CewAVE++O7FF47W
	 8NZCBdHHIshA50oG9p6VC2zC4wgcHddP8RNoGvBQcV2xeC3/UesZMlwB/7vnnWVWwP
	 cNx9i+42gIg2z8F5+dy1wFmE8nMvcLE3/Fh4eYafZ/sSFi2Qs7wz+ht/P08OfOmjNY
	 VEurvInloOz3XGiH3pDPNI8fDzNsQ6gOU75Rqja+/CVSen2hhgd/qKDNZrVleSMEV5
	 YHm6wN3xdWFAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B453C8073B;
	Tue, 29 Dec 2026 23:39:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 15E7F9D5
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:58:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EF9A540127
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:58:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sn08_01_zeje for <u-boot@lists.u-boot-project.org>;
 Tue, 29 Dec 2026 22:58:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 0510940087
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=iamtambaru@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=IshRX3pK
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0510940087
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 22:58:03 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so52016575e9.1
 for <u-boot@lists.u-boot-project.org>; Tue, 29 Dec 2026 14:58:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798585081; x=1799189881;
 darn=lists.u-boot-project.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=oXE+GSnYGgdUuXVHcqK4/JoB5c0uS1VpAmSyRDhDfrE=;
 b=IshRX3pKD/UJ5lhgZxog2sWyjABsjEgcs9UY9wuPSm5PSHs44DoCHP7MKYLML/ih5f
 nCQMcTmD0d1dEVJ0O2t1+cSsjDTKkkqdUOWhn68V9toUQ/rw17U7OKySDz2sqGAhRxkw
 lehxH0I49EcZHy5qDJb298ZvLOaKybrbJSBEElfOsDF6P11dtVZCpfl7DzOZa2v4FP7H
 RDBbjer2eJRbLqI+xg9UKs0n4DZmEo9XbTXWhjoQAdUyppK53rIXDozj+ReCU8Z0H0Cf
 rIBePiUZbcj75HkaN6vFNPEAePj52VN+kyWu87piwyY5yltpsIQz/GWiqvRcz/oxBAc1
 kQCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798585081; x=1799189881;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=oXE+GSnYGgdUuXVHcqK4/JoB5c0uS1VpAmSyRDhDfrE=;
 b=i2R25UqSt6S7yOx3FBvIJMZAMzT94aeDv6stJcmK4ccmMNHXq4KuRCwXbR+e9h4BMS
 miBya1K20IRgMV+cviswO2RCEY3ub9gSbCWELVvxsiZzhEbPPmzOfvJYMhMDgD9bZdTs
 wceXcOs9zQNzBoLRmfBQZLEWD51P4GyS0O/49vvUx9eoA5uuTOAMxAKzIPO61dRlEj3k
 gqZTKbkcTNgA4MWNbTcJtUQ9oNQE5MtSH95TCxsGbJBAI03h4Rxm73/zHj5JQy1Z7U+s
 iXISvCAMpHT1HDHxNAyEO+rdrMfTOuyi58P4eG2fO9j9ZY4SuVVpus4kkcQ3ZeciORbO
 R03Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFRFF+dpXsXeOcBgOQEunpCYxrCXk8uPyhxNfm2xIi+rABMzotybRcW6hy/NXtxcVyRQgS5150=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uFghYL9Z8MNVOv57RG3bjq6Jaxh0YGgqAbrAKZQljqlO/xZzY/D
 nymhK6OolAZCTDdXInQceiCwkcrTYDPW6mbUY0KvVPiYVAHCgI0lDhT/ZL2gQLBnfZs=
X-Gm-Gg: AZFdTZdEORJlfN4nsefcHZPrgSw59uXboGNtU00oLTYk7KR1JoqrQtbDnY3ElTMMkpo
 RqBkReL3xG3S/2MSocq5BF5GWTErmgdC8LmfbCxUyywiU5GgW0v47WdH9fV4xAAWsGMKkpWzVWK
 uipkCw8SVhcgzKhIkRKYHN9KeIRU0AVda90A5OmTKqVX15qLpMHy9iPfIbDKOCnpsw90CXE63UP
 ilhH621gFLbcujZ6BBaGbMn+SmKdkjK3Yz3QQCdNBm+mUkoovbN4AwAlqUvpy+pfkAUYZUMwCbN
 qU+dDYNf+0oGyOcZzjxfK5K4v9jEgFhtAFjM9Z3ctkE2GT8bR08FBIGgbZenE7BD4eucmXj35/V
 5q7XZ9NdZgdzwOc1SImw+C5FlhN14GYIZjIHbaMTmbvhoZ0hFccbUcu6EK8e1rIX7Gc7QEMYj0h
 PHcZr+MOQWCn8S1j7wZbliiH2PJmcrdc4dHbWaxpSQijK6AcDo7TzpB5vgqnbKsht/OByx1m1Yx
 l7dMuPfXl6wKfPsplIuVvV4NRpFLM1jKuSnZwfxWlE+oim9U/xfl+5bpsga5HmxhM5pIl1J8AOF
 JyPqsyiVy9HpQJd/kNG0lhEr+aqd34y5f9gJwtyOgK4OnxHAywJnMA==
X-Received: by 2002:a05:600c:4f4a:b0:4bd:b570:c596 with SMTP id
 5b1f17b1804b1-4bdcf8ba046mr405064945e9.11.1798585081522; 
 Tue, 29 Dec 2026 14:58:01 -0800 (PST)
Received: from [192.168.1.2] ([2a12:bec4:1bb0:b36::2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2a5171sm987126685e9.2.2026.12.29.14.57.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 14:58:00 -0800 (PST)
From: Tamerlan Baziev <iamtambaru@gmail.com>
Date: Wed, 30 Dec 2026 01:57:49 +0300
Subject: [PATCH] mtd: nand: raw: zynq_nand: Read OOB when requested in
 on-die ECC mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-fix-zynq-nand-ondie-oob-v1-1-99221ae4f479@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ7CMAxE0atUXmPJTaOAuApi0TYDmIUDSUGFq
 ncnwPJJM3+hgqwotG8Wynhq0WQV7aah8dLbGayxmpy40LpO+KQzv192Z+stcrKo4JQG3gXvgwi
 8bEH1fcuo01/5cPy7PIYrxumbo3X9ANSKPbt7AAAA
X-Change-ID: 20261230-fix-zynq-nand-ondie-oob-8644600e407e
To: Michal Simek <michal.simek@amd.com>, 
 Siva Durga Prasad Paladugu <siva.durga.prasad.paladugu@amd.com>, 
 u-boot@lists.u-boot-project.org
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Tom Rini <trini@konsulko.com>, Tamerlan Baziev <iamtambaru@gmail.com>
X-Mailer: b4 0.15.2
X-Mailman-Approved-At: Tue, 29 Dec 2026 23:39:50 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In on-die ECC mode, ecc.read_page is bound to
zynq_nand_read_page_raw_nooob(), which ignores the oob_required argument
and only reads mtd->writesize bytes without populating chip->oob_poi.

Callers that request page data together with OOB through ecc.read_page
(such as flash-based BBT scanning using MTD_OPS_PLACE_OOB) therefore fail
to see the BBT signatures ("Bbt0"/"1tbB") and version byte. On scan,
U-Boot treats the BBT as missing, rescans factory markers, resets the
version back to 0x01, rewrites both BBT blocks on every scan (causing
extra wear), and can silently drop bad blocks recorded only in the BBT
or without a marker on the first page of the block.

Rename zynq_nand_read_page_raw_nooob() to zynq_nand_read_page_ondie()
and delegate to zynq_nand_read_page_raw() when oob_required is non-zero,
leaving the data-only path unchanged when oob_required is zero.

Tested on Zynq-7020 with Micron MT29F4G08ABADAH4 (2 KiB page, 64 B OOB,
on-die ECC enabled): after marking a test block bad, the BBT version
(0x02) and OOB/ECC bytes persisted unchanged across reboot and matched
Linux, whereas previously U-Boot reset the version to 0x01 and rewrote
the BBT blocks.

Fixes: ae798d2e7de0 ("mtd: nand: zynq_nand: Add nand driver support for zynq")
Signed-off-by: Tamerlan Baziev <iamtambaru@gmail.com>
---
 drivers/mtd/nand/raw/zynq_nand.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/raw/zynq_nand.c b/drivers/mtd/nand/raw/zynq_nand.c
index ca1aff25a52..41e26d47fa1 100644
--- a/drivers/mtd/nand/raw/zynq_nand.c
+++ b/drivers/mtd/nand/raw/zynq_nand.c
@@ -518,9 +518,12 @@ static int zynq_nand_read_page_raw(struct mtd_info *mtd, struct nand_chip *chip,
 	return 0;
 }
 
-static int zynq_nand_read_page_raw_nooob(struct mtd_info *mtd,
+static int zynq_nand_read_page_ondie(struct mtd_info *mtd,
 		struct nand_chip *chip, u8 *buf, int oob_required, int page)
 {
+	if (oob_required)
+		return zynq_nand_read_page_raw(mtd, chip, buf, 1, page);
+
 	chip->read_buf(mtd, buf, mtd->writesize);
 	return 0;
 }
@@ -1194,7 +1197,7 @@ static int zynq_nand_probe(struct udevice *dev)
 		 */
 		nand_chip->ecc.mode = NAND_ECC_HW;
 		nand_chip->ecc.strength = 1;
-		nand_chip->ecc.read_page = zynq_nand_read_page_raw_nooob;
+		nand_chip->ecc.read_page = zynq_nand_read_page_ondie;
 		nand_chip->ecc.read_subpage = zynq_nand_read_subpage_raw;
 		nand_chip->ecc.write_page = zynq_nand_write_page_raw;
 		nand_chip->ecc.read_page_raw = zynq_nand_read_page_raw;

---
base-commit: af98660d5964864feb70e7a7b5d963725e11c1fd
change-id: 20261230-fix-zynq-nand-ondie-oob-8644600e407e

Best regards,
--  
Tamerlan Baziev <iamtambaru@gmail.com>

