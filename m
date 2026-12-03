Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B377606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 05:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Rf4xTTDe;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eJOSgpq2
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AF74485352;
	Thu,  3 Dec 2026 05:03:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jANHfFTx2Z4u; Thu,  3 Dec 2026 05:03:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 932FD85356
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796274226;
	b=X1M+rSDx0qNNtkWIKUJGhyKTrWudPlVQ41G94++npErG855KbFFME6R31G9r4VDEJ7jn
	 7jRAyxItl+m7muHDm1jZ2194bXOFYH84q71GaK+b7VYHLAtcpvbesgpzUNIHb+hJv06sD
	 eyKJWNHF6fM9OKHOC9qNaQo7vsHIK81qvB3NYRIeBwLA5kfpM4bwKMRJY69p/XpPY1IAD
	 AQmlpSYQ4xOgLPy3y72iL+MPDWxXGRQfoLlxOstHn7JaZ0oBUXRx7lEZgAbYwtJA4MaUO
	 ADoXqpFik927aJfrRznpoLlVx+hllCdfbQCyANTy0+0G4I+SEJgMwZFPSWe3Vlkh/wA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796274226;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Received:
	 Date:In-Reply-To:Mime-Version:References:Message-ID:Subject:From:To:
	 Cc:Content-Type:X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=yOzRJDuRUddZYitBoF0+aNfxBRymyp7LLSzbAbCWo/s=;
	b=fGs6ZMY/VfHFFxhpy20TYvXtgBXyMticShcN1N3v7TVmwrY5P9UaJGGdkhpB3troL3MK
	 3dRjE02vAhYaHNWwWSHsQ81OYt1sJ/eLSdvUBkgpQhCG2nl5gV3ycUoZiqsl/3VG1ty3+
	 WzVWURryNfZWGmXGMOQJNXvmsw+PWL6rN4i6HVAAtJ24krQCrh0ewhZf2B0/XtWT8TF7F
	 3RvSlusjYpldwxE7fpQpNMDV03VJiXEAwqz/VyRVd2r8Rc8JozoRUm8y14XvUt6bStbvY
	 w2PgqrRNJYn2OPVVmHxbS+PywOVyipArsrc8YTs7AM9BLROef2bjT2cc+f6GXGmUXiw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796274226;
	bh=yOzRJDuRUddZYitBoF0+aNfxBRymyp7LLSzbAbCWo/s=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rf4xTTDe1mHU3kq9+OjA/yxiGVobcHQYO2H4jF82LdMKVgMEEJHC5v4KK/Hk/bB5L
	 1AEmSqjbWv77U+43EkYsRdNWrfk2NqAlvbOlulTdSRtSYPfzb+6Mr9CW64aNv6mzqX
	 W0c5gQyXpuY9bPVsSsv9DJ9LNGJbKqKRXHCQde9KRVRb0vWTP1cmOG26wh7JFU/MCW
	 SDz2smJ++0wsL4jecRHWE1o0OkCT+RNuEBzM6thUUo6didL99ShtF5V1RQgieLAFpu
	 5T/t6y2d3oh6BKsAThBVFmOk5G87y+R/c+BRqHORSIS4X9pzUmjATacIBqt9nzO1mJ
	 EalaUAMFwiGnQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 932FD85356;
	Thu,  3 Dec 2026 05:03:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C01B2C7
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 02:22:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8E3E74009D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 02:22:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KWUXZ-rh1l9p for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 02:22:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E241F403FA
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::47"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::47; helo=mail-oa1-x47.google.com;
 envelope-from=3rtiqawgkbo0uy523v93x55x2v.t53b-s55a2z9a9.b-s55a-6850vta.58x@flex--dholmesm.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=eJOSgpq2
Received: from mail-oa1-x47.google.com (mail-oa1-x47.google.com
 [IPv6:2001:4860:4864:20::47])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E241F403FA
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 02:21:59 +0000 (UTC)
Received: by mail-oa1-x47.google.com with SMTP id
 586e51a60fabf-45e83fd0663so11319089fac.1
 for <u-boot@lists.u-boot-project.org>; Wed, 02 Dec 2026 18:21:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796264518; x=1796869318;
 darn=lists.u-boot-project.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=yOzRJDuRUddZYitBoF0+aNfxBRymyp7LLSzbAbCWo/s=;
 b=eJOSgpq29LIg4x7zDJGo0yXnwU50rO7MNTukG8O3VT+t2OhkZtm3YxkfqMJKzCk6pE
 kd8KBjjurhvStaFQTW7pv2dVZS1ecXztg2V/7ex7VU9S7HgbtWbZLKqsyCJ3kaQV/oaa
 cEQL7jU03uy12lHAjnR/hN2PEBuhhrjwgvS2WUGMjtzuiVkWmT9szXdcHVOFYhsA8+hR
 kVjzeeyUufqVInUc982qPLmr8u0KFh3YVjgEQxJHMe6SMRjUqelHsmA+US39LeHT2YvJ
 1z7iApRrsBicPmMfRaAoG68x9Ete/EKcjkH008jnOpE2jFi/bUrQcwsqltYnKSIOJI0F
 RB9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796264518; x=1796869318;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=yOzRJDuRUddZYitBoF0+aNfxBRymyp7LLSzbAbCWo/s=;
 b=L6Pv6qav6GKspLuSeoNhfztoVwy4HRdeugBgL223IlDWTdWdeO9K0e8opFvDU0yBll
 L03oJpbVTRa8k8X765lTDunl6pTYwahK2MXV5RmJRlDSVBy6J+Ju1FMw7yf4Wwvy0dZK
 s0iTvUwGxoLYxMxOGWCbWqfbkWI3ohZ3ZIBtEleOJV82lDdLMONdJi2a4lG8UMjJ9Xgw
 whM5M0A2QbjPwgaz4Fh7mNV80JdJi+Pwx6ZJp6HTE/0id3ZhQFZi86Oq29HDy7q6yRH6
 h+by5dTDNvsOs1rdW9zav9KLhStNvMH7tE6SAv+qnLRtE6SxZDbt7PLtalFeMPSx+QIN
 ZK3Q==
X-Gm-Message-State: APuU4Z+l8b9K4LuUpTOBcAiSyjJegBE5nhNyjRLliMMUG+9Wo2ovs7iX
 p0lnXpEmoGfMnaccHP/0q0OLJobZwoW/BfBFkryEQFuvkw86xORB+X+z2aH+Lqj9eiezV9IRzEV
 AHqUwflDpUl3Wr9Y1iAmpShHqTyjitvKWbJrDBgMKBNzEB24LfC5uXWMqPD3n9w4IvAM2I7CDri
 Pr0CWT8iTJ9sfewH5eWLjOAjzock7KLRKMHZzzvVdigpsb5x711OrbqeKhnr0=
X-Received: from oacgd24-n1.prod.google.com
 ([2002:a05:687c:22d8:10b0:494:a4d4:8e0b])
 (user=dholmesm job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6871:3421:b0:4b6:5f8d:29a3 with SMTP id
 586e51a60fabf-4bc858fe4efmr38320112fac.62.1796264518028; 
 Wed, 02 Dec 2026 18:21:58 -0800 (PST)
Date: Thu, 03 Dec 2026 02:20:39 GMT
In-Reply-To: <20261203022028.01-00-dholmesm@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203022028.01-00-dholmesm@google.com>
Message-ID: <20261203022028.01-01-dholmesm@google.com>
Subject: [PATCH 1/2] tpm: tpm2_tis_mmio: Read reg size via
 dev_read_addr_size_index()
From: Dan Holmes-Mitra <dholmesm@google.com>
To: u-boot@lists.u-boot-project.org
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Tom Rini <trini@konsulko.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Thu, 03 Dec 2026 05:03:38 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-23.4 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tpm_tis_probe() previously called dev_read_u64(dev, "reg", &sz), which
reads the first 64 bits of the reg property (the base address rather
than the size) or fails outright on 32-bit #address-cells/#size-cells
device-tree nodes.

Use dev_read_addr_size_index(dev, 0, &sz) so both base address and
region size are parsed according to the parent bus cell widths, and
reject zero-sized regions.

Signed-off-by: Dan Holmes-Mitra <dholmesm@google.com>
---
 drivers/tpm/tpm2_tis_mmio.c | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/drivers/tpm/tpm2_tis_mmio.c b/drivers/tpm/tpm2_tis_mmio.c
index fc62dcda9e..5c53f33b03 100644
--- a/drivers/tpm/tpm2_tis_mmio.c
+++ b/drivers/tpm/tpm2_tis_mmio.c
@@ -83,16 +83,12 @@ static int tpm_tis_probe(struct udevice *dev)
 	struct tpm_chip_priv *priv = dev_get_uclass_priv(dev);
 	int ret = 0;
 	fdt_addr_t ioaddr;
-	u64 sz;
+	fdt_size_t sz;
 
-	ioaddr = dev_read_addr(dev);
-	if (ioaddr == FDT_ADDR_T_NONE)
+	ioaddr = dev_read_addr_size_index(dev, 0, &sz);
+	if (ioaddr == FDT_ADDR_T_NONE || !sz)
 		return log_msg_ret("ioaddr", -EINVAL);
 
-	ret = dev_read_u64(dev, "reg", &sz);
-	if (ret)
-		return -EINVAL;
-
 	drv_data->iobase = ioremap(ioaddr, sz);
 	tpm_tis_ops_register(dev, &phy_ops);
 	ret = tpm_tis_init(dev);
-- 
2.56.1.911.g883d8bcb20-goog

