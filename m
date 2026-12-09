Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01ACD606A31D
	for <u-boot@archiver.kernel.org>; Wed,  9 Dec 2026 10:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aiPbzcsz;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=fN95cLgg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E9EAD81EB8;
	Wed,  9 Dec 2026 10:09:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iqaBIaS3bqfD; Wed,  9 Dec 2026 10:09:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D448F81EA3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796810990;
	b=qfG0d3oalL1QwOfJqgjxs/PeneGGUFU+5T5oWJKSxP7rhLbj1pmQ8op+DEcCsmzDvoZy
	 PaUOtkskVOHR1BKNrYgKI07csbYEsb9QMPS25MNVwnLNsnF0JcZijVhV65X7tsUioGmVC
	 Ym/H+gFFUY8docF4r1nD7NaueCt2lw8dNaTOV5ryXyjsVUt3iWmV4PgLbhdoyxwAwesBC
	 Y03HSzMt6Ub+ZU3LhiFKQ0Ag3Jw9TkOEjyoiXigHcfZvK195a00w43ubfaaVwPy7NAKWQ
	 dwkL4LSLmc5lCBmu5BcODo9WQ9FUeoUDIJfdIipsmxg5YxkqmPGQg2rj65g0QQRF7fQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796810990;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=RKlcpCAbni30OAyDfbF+5bqaqAi79/hM8tLY7nohmy0=;
	b=CIP8ta/demIKrdzcaED7ER4+LPpPnwPdMFXXFrVoWnqrBfv6VmO/frU6CMVYlewzWlYU
	 AIiXdAGlEuA8jzNhc/RDNbgm4o5WHFa81KvfFkMgRtBBxnzZAYzikX/fEGO11PDp3WGrs
	 6bFDfZdA1AzF+kGFliqciInn0bEP6E8SbmX8VA9E6iNH5ZYtWgFhogWloQ36p+hWYfDao
	 0RzbnHXCPI8NqMcAXRVaOT2UHEASuJZtk+Il+6fTpx6q89eDqj52OCWQHVxde5DdtTE+/
	 dxpmPt0d25CAh3rlLCkpfYL/8Y7GDEiAhyn3giEJK+yi/ql/+GcfCVIgQvm07XFv6fQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796810990;
	bh=RKlcpCAbni30OAyDfbF+5bqaqAi79/hM8tLY7nohmy0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aiPbzcszk8mREdCBu6EidGkUXhTBYUp0nRPuvZJR5zQNxpcML9SYQSsJCMlZ76XnR
	 x3YVYltwC56tXxtnzsYmHZEyZkHso7LochI2JZKeA3zw1AT18VnRaZbj0sswpp0Ioa
	 JAGqI14vSFcuds4OfKtF2XoR93Hy19kfJ6IbOAGu9TS60nl+tEHpH/fTUVEEtAgQvV
	 NC6pxGE5B9yYRvPVfzsWgUi+Ub/csqej4DpWcMlvHh/a3YxCKGVnvMq2dMp3RB+Yb+
	 9AH9CjhoL3/DowzJ94kVYHQrw/EbNJ/41IoGzIwcydZGC+2bcC6pRWeVyCet1FEIbS
	 HL8Cpgdt3VLYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D448F81EA3;
	Wed,  9 Dec 2026 10:09:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A61909E2
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 982D34040B
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hrxRegYRSo_R for <u-boot@lists.u-boot-project.org>;
 Wed,  9 Dec 2026 10:09:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DC4DF4040C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=185.246.85.4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=maxime.chevallier@bootlin.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com
 header.a=rsa-sha256 header.s=dkim header.b=fN95cLgg
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DC4DF4040C
 for <u-boot@lists.u-boot-project.org>; Wed,  9 Dec 2026 10:09:45 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id DDCD94E41921;
 Wed,  9 Dec 2026 10:09:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id AE33E601DE;
 Wed,  9 Dec 2026 10:09:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9D43311ED08F4; Wed, 09 Dec 2026 11:09:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796810982; h=from:subject:date:message-id:to:cc:mime-version:
 content-transfer-encoding:in-reply-to:references;
 bh=RKlcpCAbni30OAyDfbF+5bqaqAi79/hM8tLY7nohmy0=;
 b=fN95cLggcEW6YgH7TOYbymvLu8nrBJ0yZ8wAbeFBLKYsL8jLIsoszKQCp3pP4tEQbFNtdm
 gWDdRKyx7iL5qDPzOuQtk66g1fxmYiaqXj9Tlv6GObHfasRo+I0XJbSs76vs9uD++nEspJ
 sEaRuujIRh7dWO3/DkN5kKMEXS4y13QELkki3360MTuU3fzLX/D3n0LvP6e/wh+UlpbnQ9
 AW6N0u7TrHaw9d/oj678HaAaScftPTmBbbJlwLUt8w3vT5/G5pSHeBkTeSLf2nCqOnmIVQ
 BWv+9sgTevahmGUhSntNn02sKc+OpCD7esyDfMbFiwSWNy6uKlQvWzrf5O0B0g==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: Tom Rini <trini@konsulko.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Aaron Williams <awilliams@marvell.com>, u-boot@lists.u-boot-project.org,
 Naveen Mamindlapalli <naveenm@marvell.com>,
 Subbaraya Sundeep <sbhatta@marvell.com>,
 Bharat Bhushan <bbhushan2@marvell.com>, sgoutham@marvell.com,
 George Cherian <gcherian@marvell.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Stefan Roese <stefan.roese@mailbox.org>,
 Miquel Raynal <miquel.raynal@bootlin.com>,
 Paul Cercueil <paul.cercueil@bootlin.com>, thomas.richard@bootlin.com,
 gregory.clement@bootlin.com
Subject: [PATCH 2/6] arm: octeontx2: Allow using the sysreset reset_cpu()
 implementation
Date: Wed,  9 Dec 2026 11:09:26 +0100
Message-ID: <20261209100931.71325-3-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209100931.71325-1-maxime.chevallier@bootlin.com>
References: <20261209100931.71325-1-maxime.chevallier@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CN10K resets through a PSCI call, for which the SYSRESET_PSCI provides
an implementation. Allow selecting CONFIG_SYSRESET_PSCI by guarding the
existing empty reset_cpu() implementation only for when SYSRESET isn't
enabled.

Co-developed-by: Naveen Mamindlapalli <naveenm@marvell.com>
Signed-off-by: Naveen Mamindlapalli <naveenm@marvell.com>
Co-developed-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
---
 arch/arm/mach-octeontx2/cpu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm/mach-octeontx2/cpu.c b/arch/arm/mach-octeontx2/cpu.c
index 0a44af71a40..5f7163a81c4 100644
--- a/arch/arm/mach-octeontx2/cpu.c
+++ b/arch/arm/mach-octeontx2/cpu.c
@@ -67,6 +67,8 @@ u64 get_page_table_size(void)
 	return 0x80000;
 }
 
+#if !CONFIG_IS_ENABLED(SYSRESET)
 void reset_cpu(void)
 {
 }
+#endif
-- 
2.56.1

