Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A41606A31A
	for <u-boot@archiver.kernel.org>; Wed, 23 Dec 2026 23:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rt25VB8K;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCpLovdR
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 44D4360BC0;
	Wed, 23 Dec 2026 23:48:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9a72ke2d04zp; Wed, 23 Dec 2026 23:48:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B348C60BC2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798069713;
	b=kjjv/FM0VKn78Ju2m4dmJllPn+kZasoz7Dutc1jspa9X+Y/MnbRL3Yjs4cmiJ0EB1xAS
	 t1z5kI3HdaLxcieEySbukagesekY9YhcXITpOOFOl6UnBjAB2ivLqkrmf212QbXcHAAW5
	 poVMr+29b+6rQAIuT66ITIILZ87kdgjR16/cUJbAoBAJae5exRhC6VyD+TMbDGzxJ6AVx
	 XfaRHt84hUhuc06UNikDUFvDqE8dY0CmcIrmOgdOX2J9fNob/SHN59mFv9ONPIWWmPpyp
	 zKkpN1vWTsO8pfEyxv3pXhs4AqXF+lglv+vdFR/v+7n4+K+tS5OBK1Xg+OEPkGc2Nfw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798069713;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=EEiRPMacf+nXNbEJ7FOwGY+ImYC9WsIaAdELfR90rzc=;
	b=VCuXqqYZuS5zjU1qPHEfVY+TXExsNUsa4mIY/tE51L40bmNu6g0mceV/1Y6BFa8gKaUN
	 ollTvL6/J0GkbeqFBFytTTKImOmSNAHdEtwlOUDD96KJH8xxURg8Sq6gZwp3/kTqi7obr
	 0EqjgvTRIcynAq0/g8zfWjD8PDdGrkT/XvbRmUk3/mUgRCg9rWtxhZEJUwmx+TYvsT7ln
	 T9gzaqwEW8cEPXcfWQ0Q3f0YmIO7wzMlIvTJWYCJvQWFYBcX5TKbHUO2E4YCYabld7lkM
	 qYdTOpldTRY0wOkIB9llAvOfjryZZrKCTdroqu5j1wrWzFox01ulbulo3YOWvov6G1Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798069713;
	bh=EEiRPMacf+nXNbEJ7FOwGY+ImYC9WsIaAdELfR90rzc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=rt25VB8KIEvrfsHy+1jWPqVnYrjHFnPyJ/PK4Gy0DJqmB3Ck+mqcy3jlkEfj503cG
	 P25qB66jirEAPEaqPHnA3tGgABHxvZup3DMtjcTypKapBBkUYUd0OM25XajyAIwiU/
	 1oIk8AxNB1wRuvJq1loW4UNE3+Xcogo/HeEzlJqhMUuGeHQPlsQkRNYuLkqDNuRSYV
	 WM/SOPXCk+nSLJ0pPA09xLg6zefg2vRfF0HpGvDT8aXopsl6Mt6t9VFbv5kQ6xBPUA
	 ggvWHiqQAhY8rXwiFk0vR4nnZpPi23v6HtUTheliex6a/3r55bw0moRZycxB60H9YR
	 57TwG2LRGWgGA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B348C60BC2;
	Wed, 23 Dec 2026 23:48:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 748D53C4
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 58B5D401F3
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PtiVkGOobVoV for <u-boot@lists.u-boot-project.org>;
 Wed, 23 Dec 2026 23:48:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 8B5BC4008F
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+iav.iav.lv@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=hCpLovdR
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8B5BC4008F
 for <u-boot@lists.u-boot-project.org>; Wed, 23 Dec 2026 23:48:23 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B5E304096D;
 Wed, 23 Dec 2026 23:48:22 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 6DCAF1F000DB;
 Wed, 23 Dec 2026 23:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798069702;
 bh=EEiRPMacf+nXNbEJ7FOwGY+ImYC9WsIaAdELfR90rzc=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=hCpLovdRIINtum0+4FmdEvxKM4PVTMINd6jtQiyvaCkaV5ZOkObwjQpBA3FBElzXj
 6PROSS4qmGiOJk0F5qV88CxAXH5h55DDvTjvIgEJsNABN+ZlolFmOnv4J9MrCKgjse
 IbQ6tuIRM9YGBaJ58XjEZvkbSKZcMU9yUX/sqKsGSBwhECLq9HR4UBVxhNHGfiEEdh
 i5vSYVtDiuyl5YVgRoP7/5ZDpBpBkP6/0VcMsIBqF8hCUyr/Rg/7mGrW7i+ogC+fxE
 cXYg/3rPYL5kt3NRQPmvL/MwmAtgWLmMSHnqcPDovgydg/iabLxHmqWmVkFvAIoNX4
 zIw99DpS7LDOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id F095057221;
 Wed, 23 Dec 2026 23:48:20 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Wed, 23 Dec 2026 23:48:09 +0000
Subject: [PATCH 5/8] scsi: pass a 64-bit block number to UNMAP
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-scsi-above-2tib-v1-5-9d4eb81deb03@iav.lv>
References: <20261223-scsi-above-2tib-v1-0-9d4eb81deb03@iav.lv>
In-Reply-To: <20261223-scsi-above-2tib-v1-0-9d4eb81deb03@iav.lv>
To: Tom Rini <trini@konsulko.com>, 
 Mark Langsdorf <mark.langsdorf@gmail.com>, Andre Przywara <osp@andrep.de>, 
 u-boot@lists.u-boot-project.org, Gabe Black <gabeblack@chromium.org>, 
 Hung-Te Lin <hungte@chromium.org>, 
 Varadarajan Narayanan <quic_varada@quicinc.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Piotr Wilczek <p.wilczek@samsung.com>
Cc: Aswin Murugan <aswin.murugan@oss.qualcomm.com>, 
 Aristo Chen <aristo.chen@canonical.com>, 
 Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 =?utf-8?q?=C5=81ukasz_Majewski?= <l.majewski@samsung.com>, 
 Peng Fan <peng.fan@nxp.com>, Casey Connolly <casey.connolly@linaro.org>, 
 Denis Mukhin <dmukhin@ford.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Ricardo Pardini <ricardo@pardini.net>, Shi Liang <dolphine1209@gmail.com>, 
 Urvashi Sharma <urvashi.sharma@oss.qualcomm.com>, Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1163; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=0F+jaPT0Z4FSG0nPtQSLAETKZly6v3AnmtrTgvdDx6M=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNk6sQeMn70Rt1jRtbHooJ9sN7P0jUfRS/Sk3H+ui7TsK
 VfyMz7bUcrCIMbFICumyDLhkMatjCVX//p7mD+AmcPKBDKEgYtTACby8AAjQ2d5pnVUnekU1ZdH
 qhq4GI00Wi24Jz45H7tNZPFBzt/SkYwM/Sde7zCbceyOjHQ+L+cc/rVMO/bfX36c32j67ZTs85L
 LGQE=
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Content-Transfer-Encoding: 7bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: iav@iav.lv
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Igor Velkov <iav@iav.lv>

scsi_setup_erase_ext() leaves the upper half of the block number in the
UNMAP parameter list at zero. "scsi erase" above block 2^32 discards the
blocks 2^32, or a multiple of it, below the requested ones.

Tested in QEMU with a 17 TiB UFS disk.

Fixes: 7dd49a9264a6 ("drivers: scsi: Add 'erase' support")
Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/scsi/scsi.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/drivers/scsi/scsi.c b/drivers/scsi/scsi.c
index 0bdee0999fa..cd9f2ca8050 100644
--- a/drivers/scsi/scsi.c
+++ b/drivers/scsi/scsi.c
@@ -136,14 +136,7 @@ static void scsi_setup_erase_ext(struct scsi_cmd *pccb, lbaint_t start,
 	param[2] = SCSI_UNMAP_PARAM_RESERVED;
 	param[3] = SCSI_UNMAP_PARAM_DATA_LEN;
 
-	param[8]  = 0x0;
-	param[9]  = 0x0;
-	param[10] = 0x0;
-	param[11] = 0x0;
-	param[12] = (start >> 24) & 0xff;
-	param[13] = (start >> 16) & 0xff;
-	param[14] = (start >> 8) & 0xff;
-	param[15] = (start) & 0xff;
+	put_unaligned_be64(start, &param[8]);
 	param[16] = (blocks >> 24) & 0xff;
 	param[17] = (blocks >> 16) & 0xff;
 	param[18] = (blocks >> 8) & 0xff;

-- 
2.53.0


