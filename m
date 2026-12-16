Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7A9606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 15:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MUt7n5mr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bMCJophN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB2944105F;
	Wed, 16 Dec 2026 15:58:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KAQ1f5uQCexq; Wed, 16 Dec 2026 15:58:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EBA7140B5B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797436711;
	b=fV5GC0bpvTddaTYDdM2bg1gzbSa9sLutdGn2BNKOz25Dp+tqcnEMDR8BMoW+IjbEWt6I
	 BDjT1gHbF44g1bSsdf7Ar5tv7bcqZJS47Km4tJcXEK8szUjSLqGCIPxpSZejdAFVtFPga
	 rYbD1dHl1za1xMJGu+gJY2wSuy2p1f1jYRTMkwGOOP9F6VNBM/lKLJ/wAd4M98K9gUZDK
	 hHc3KNRZaALwErw6IOGdp291TdVtMW6A3RsHYoIWgqhV8S0Xv3reXTk/dzlAY9UAe4caS
	 ZitzY19gSr5peYHnl5+Dks42u+To9sCyCdJzjyqcN+8MJidnIRVbQ4O6V5vA4EJ9qOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436711;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=sGI6RZbm+zBeXcczRSg0BbaVc/LatFNd4l9/p1EwEg4=;
	b=i/YvOLClPajZdfEjG2/q7u/AY2jcgTVwzPPNSGt7h5pLcKubaikq/q9/9SjDmPY+jNMv
	 F6u9issdtDLOO0ycOAW3pBmUbuSTzMtNpg/q3XAf/HNmm5epGr/e8WMOQddbMGd79QPRI
	 53RpksFlrbb5Edn4Xb8cblRZGsQPQ/PJAT/Qe5ngA7+ZjP961ytjw5uJgqqYQirPQ0muH
	 mcjFqfpz9KSYBouhbCthq/xvl7u8v9M7AYW+b7mXZlhIgT+6OD0TlrqqM+acAVKP7f7Td
	 snZVvSRnk9URTFCQrF8gvVqwAkM6TR+ejeVsdM7OP7QtiqMP84ZTjpVR2/PhULhTziQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797436711;
	bh=sGI6RZbm+zBeXcczRSg0BbaVc/LatFNd4l9/p1EwEg4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=MUt7n5mrOj7NFi4c/+j+7xmnfYWqACJTwtRIHibK6RXGGoo2QanDUqrVa9mxCmU3m
	 27ArAhqGv4QycPlyRACLYkaW27ghj0OJ3qSZaGzVX1+aN+pAn0tVNz+QHtrdgcRC0c
	 EKj9j94v7L2rEPHMhjn8rXk5yX+CQU0RYCmCEDU4NBhZq+DI6Bp38n9K390klSWca6
	 wh1qPgtmWspywJx3OtnANx9NCVr0cF5fFxliW5g1IWDmkJrvie/HBxoF40iWYdEE9S
	 JE9I2LbbhGeNb1GIbI5Ssm/T9o7OGWw1EA1TCo3MQ1JSKrEqtAEUF6dcGPcgHfJwGp
	 I941Vj994sPHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EBA7140B5B;
	Wed, 16 Dec 2026 15:58:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B88252FB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:53:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B62C88213B
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:53:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EHSxYGo_nEm3 for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 15:53:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0CDED82145
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+gollusciolorenzo.gmail.com@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=bMCJophN
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0CDED82145
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:53:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id A3FB262B5A;
 Wed, 16 Dec 2026 15:53:01 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 746961F01565;
 Wed, 16 Dec 2026 15:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797436381;
 bh=sGI6RZbm+zBeXcczRSg0BbaVc/LatFNd4l9/p1EwEg4=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=bMCJophNvQYxCfQl/SJDpao/aEgcGeNnyippS9W0CvXZapLxW6qxSNGEx6dT7ihR6
 x7w2HQIMz89EDl60KEZg8tOLKZnChDnrPiUYqIr4Cq2YlDqSDwpGmXtFI+7L5NbB/b
 ywz4sy7tC5kSke1KDqKrzpo/kjUw6CKmKz6yhUyIjtMuXINoWrq3OhCd4TSnHbBs5c
 50Dy3iD7MlM3naklwuHgQQfQ7+pN75yeJL2gUGOk/1N6C28kKNTboxvea02G/o7cnD
 ueSrERwUoLuQxoGAyiAqJmD1NODTfk12GVkWvs8c9bwzaxk2U1kqtdMd3FNtS7fNWC
 vPvhzk7EXHJwA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id EE75F547B6;
 Wed, 16 Dec 2026 15:52:59 +0000 (UTC)
From: Lorenzo Golluscio via B4 Relay
 <devnull+gollusciolorenzo.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 16:52:59 +0100
Subject: [PATCH v2 1/2] mach-snapdragon: fix PIE
 LNX_KRNL_IMG_TEXT_OFFSET_BASE default
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-qcom-pie-button-fixes-v2-1-3bbe9669c42e@gmail.com>
References: <20261216-qcom-pie-button-fixes-v2-0-3bbe9669c42e@gmail.com>
In-Reply-To: <20261216-qcom-pie-button-fixes-v2-0-3bbe9669c42e@gmail.com>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Lorenzo Golluscio <gollusciolorenzo@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436379; l=1056;
 i=gollusciolorenzo@gmail.com; s=default; h=from:subject:message-id;
 bh=UQR7SeYuz54d1sPKyzqAOMKgr7K1+oKMyWA4EA2wubE=;
 b=t0tqldCs+8asUBTHpuL7pz+WwOKknZv0/hyi2kQE5NMZ1KIpv37kosBCMqmaz50mOvjq8r9Qh
 Ai3AZQovrRzBVKa+0rHFHURNZIKJgQ619bKfpFffDWOw3HTxt0wjj8b
X-Developer-Key: i=gollusciolorenzo@gmail.com; a=ed25519;
 pk=vjvEHm9EM/iCs/65F4jmg3XrFaZZvYGvZQRkjy5izFE=
X-Endpoint-Received: by B4 Relay for gollusciolorenzo@gmail.com/default
 with auth_id=1767
X-Original-From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Wed, 16 Dec 2026 15:58:22 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: gollusciolorenzo@gmail.com
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

qcom_defconfig enables CONFIG_POSITION_INDEPENDENT, which sets
CONFIG_TEXT_BASE to 0x0. Because LNX_KRNL_IMG_TEXT_OFFSET_BASE still
defaults to 0x80000000 on ARCH_SNAPDRAGON, TEXT_OFFSET in the ARM64
Image header (CONFIG_TEXT_BASE - CONFIG_LNX_KRNL_IMG_TEXT_OFFSET_BASE)
underflows to 0xffffffff80000000.

Default LNX_KRNL_IMG_TEXT_OFFSET_BASE to TEXT_BASE when
POSITION_INDEPENDENT is enabled so the Image header emits
text_offset=0x0 while non-PIE Snapdragon boards keep 0x80000000.

Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
---
 arch/arm/mach-snapdragon/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/mach-snapdragon/Kconfig b/arch/arm/mach-snapdragon/Kconfig
index 2c182c7b..595e52c8 100644
--- a/arch/arm/mach-snapdragon/Kconfig
+++ b/arch/arm/mach-snapdragon/Kconfig
@@ -24,6 +24,7 @@ config SYS_MALLOC_LEN
 	default 0x800000
 
 config LNX_KRNL_IMG_TEXT_OFFSET_BASE
+	default TEXT_BASE if POSITION_INDEPENDENT
 	default 0x80000000
 
 config SPL_SHARES_INIT_SP_ADDR

-- 
2.56.1


