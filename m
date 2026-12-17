Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14132606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=eBPyEgyD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBEF7ZpQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E029441215;
	Thu, 17 Dec 2026 13:34:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5CZFZ__tJ_YA; Thu, 17 Dec 2026 13:34:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0DB67410C5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514429;
	b=o0jSQhgmdKXbvI9LJVgykUYcwCZK76l08LOU9CPmO720KiihDuQWAGgOFuGBsUvrDqqM
	 VLlbMvVUqu102HykFB8ZoR2edI4vLGZ0kjf+8Dg/+QbIb8OfFYderBCPOhjBgpqyYHZ/q
	 U3DWjqnebF5JBHzZJYDf5pJlXzHL/6ptP640zS891d8ZXnIXuKLkmoiVUIYRC9iNuB9Is
	 ugyqNxZiSzojdE/yetTK2iGP/l3tCae9+9CbTUD2mjRmv5PhDhTHj9XfdYraiaMG8NLbm
	 cLvVGAcD7VIMFpo1W7PjIckycUQWiAn8pd5WxGavvjQCvF0E3VITnX4g6NdBGH6RKDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514429;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=0cIwUfdafY5A2vBeCv+c+P1DKrooPVC6y+iOFkMJLBw=;
	b=F+THi+18HO8i/rIxk/HRfU/fK/oSM/36hmIconyB1lEdqAvqmCSdMB1GNEb+Teg/ZECM
	 YMiA1G5KBqJ69vq3BBn50YVankRHzurQaQcxb4Rr/MQdS29e5BYMSZlGfAIA2EDSFnC96
	 7qMAsWriMJxoLHbDEr/OQjepti8ssEDaQ15iFpL4TXZ6jr01SO24i9zjbFx+FyNcZORPK
	 RNn9Ze3iKvXScaY4cbuSGiu7b7rFkhkXXi46ZNwTfTwfiw5aukSEVCBa8gX/gSCc4uPPb
	 6GHQOykZ7Ts8TtUjHxx53/jxlvUYoA+/cnUQOEFade3d5bq9/p0kV5JnO/uoCYLSJjQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514429;
	bh=0cIwUfdafY5A2vBeCv+c+P1DKrooPVC6y+iOFkMJLBw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=eBPyEgyD2T/rOrpEM7uLiGQhV3C/kWJ3Ij8X4ApNV+nrH+6kPAUnOrxFB7P50M3gw
	 VqrlKKwkiIj/iFM/wFiCrRFYwxtGybZywvj/K82pqiSqfy3MMO1glFQVxnegNEGlRe
	 4Z1vzDrHqGEwuRTDJN6aCPCRVHmLCNm5dsXXiZl/fwFfmeWE3moorP8gUAV9mQjMwd
	 uoJ/21wE5UvFermnpViSvV4yMHj2x8U5c7bKCnP8tKG+Ss+SEE9UMCA9k/6J7iJhwK
	 dOncBBKrrrBtckNt2QyV7mDdTVNlhQlQP8rJLNbOmaqB+UtVxNRuzIgYAlS44pC1NU
	 joJVqHd92j6LA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0DB67410C5;
	Thu, 17 Dec 2026 13:33:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 054321836
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:19:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DF0778217E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:19:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2UOA_BpxoNBk for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 12:19:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3291182176
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=devnull+ghoker51.protonmail.com@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=iBEF7ZpQ
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3291182176
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 12:19:53 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 217814494B;
 Thu, 17 Dec 2026 12:19:53 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2D3A41F01569;
 Thu, 17 Dec 2026 12:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797509993;
 bh=0cIwUfdafY5A2vBeCv+c+P1DKrooPVC6y+iOFkMJLBw=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=iBEF7ZpQFnFUbOtDWBsddawJTXXy4j1u6tubTAZHFldRR5wCqTcsnbFXJ7F5v/n3k
 LMts7JcyqBQLACwP0x/+75EiYfF6xENg/TMNJW+EL4KESydcwAb3Vmm78iIMhLkwTQ
 TQbT+ADHr88tU1WRFFgEic6E0eaKOQ8KdP8xYe+HEZK74okDIWSVIdlPIqgaptXOZh
 9U5OAnbXpZdLT7idPPAyxXfFD8FCJJR+CEx2E2dR4dDGN9MfWJKKkgzzgqu9QfPBC1
 j84rz3oy9l5MW9amJqnG0hS2FQCS2UFTRnEaLT9of4xQo0XIDduoPLjWjILFfvyIOa
 oVsbOgOonZLVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id AD6B154C36;
 Thu, 17 Dec 2026 12:19:51 +0000 (UTC)
From: Simon Meng via B4 Relay <devnull+ghoker51.protonmail.com@kernel.org>
Date: Thu, 17 Dec 2026 20:19:41 +0800
Subject: [PATCH 2/2] mtd: rawnand: meson: wait for NAND reset to complete
 before READID
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-b4-meson-nand-reset-v1-2-7b14549199e5@protonmail.com>
References: <20261217-b4-meson-nand-reset-v1-0-7b14549199e5@protonmail.com>
In-Reply-To: <20261217-b4-meson-nand-reset-v1-0-7b14549199e5@protonmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Arseniy Krasnov <avkrasnov@salutedevices.com>, u-boot-amlogic@groups.io, 
 Simon Meng <ghoker51@protonmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1689;
 i=ghoker51@protonmail.com; s=lx06-pgp; h=from:subject:message-id;
 bh=7XcKs70kSgbOvAVRUJ+ty9WYzuEIJ4ZJU0N2mnmV6XY=;
 b=owEBiQJ2/ZANAwAIAbb8b0UVDum0AcsmYgBrI9NiDk+ryQtxS6BTZM4rzpfPj9TTU/A4+j/cp
 MWUs/MTsMmJAk8EAAEIADkWIQQqIafb7oLS167ZbQ62/G9FFQ7ptAUCayPTYhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQtvxvRRUO6bTPkg//WF6hchvYUuxbf1dxcnA5ZeeClroe4Id
 usgcgRBy++GKVDMc0aCu9jih2rItTC5u0qv+a32LEqFeUplAW3fak8lKn9wULwVmZHqT4Vj5bbz
 65G+cxGA1zMFD0AbWIcnxlaVSuW3ddcfORZk8/3oPH79TZIQd8qbyyhy4tcCwq7J4UjbF35e08V
 im4wqQlFAChOs7Uvo2dbr5WVdESVX95r0jLjgIrW6mdZdLsr9ysuTf/Y3KI1XdCJEf9XETtRndc
 0+j6oFCuIbqFV52frIZ2KsX9+E0X7LXs4hSK8jeZLfZBfUa9cNlitpzjRGE3lA14iPIvollfRpa
 y2mKn2b8pEtKy+y5ydj6HAoAse27s9FCYX2xCvSqaz4HHlUO89cMqU6RPHSdu/le9/xdjFXCJsz
 s5seRK2ro323Ok1he+wZunmDB5wjog19gD9Clb8UclnG6ljVPbJ+i/QsWLC+VXKZboFlod6FKOy
 lgyV2xnf8xbu40UXC/bmUC/r9NLeOWXvX1vehM9VzS2q3VHEwDY8QuX27qOSzoqmy4yAgsqMBT+
 L9UgVCtCgp66ZHu23ldmz+eNS/O1C2XRhEBytq2FqZ9rRyHSertcLnHh31/1OwJn30zulmxiqjD
 A/VyCZL56FCVTFkQ0f3THIM8hLOQwIq6vtJvb9qZr5N0cvQwEjxs=
X-Developer-Key: i=ghoker51@protonmail.com; a=openpgp;
 fpr=2A21A7DBEE82D2D7AED96D0EB6FC6F45150EE9B4
X-Endpoint-Received: by B4 Relay for ghoker51@protonmail.com/lx06-pgp with
 auth_id=1910
X-Original-From: Simon Meng <ghoker51@protonmail.com>
Content-Transfer-Encoding: 7bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 13:32:37 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
Reply-To: ghoker51@protonmail.com
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Simon Meng <ghoker51@protonmail.com>

nand_reset_op() issues RESET without address cycles. This skips the
wait in meson_nfc_nand_cmd_function(), allowing nand_scan_ident() to
send READID while the chip is still busy resetting. Identification can
then fail with -ENODEV.

On a Xiaomi LX06 with a Toshiba TC58BVG0S3, back-to-back RESET and
READID returned 00 ff instead of 98 f1 in all 1000 iterations. A
downstream fix that waited for ready after RESET had no failures in
1000 iterations during the same boot.

Allow tWB and drain the command pipeline before polling NAND status.
Leave status mode once the chip is ready, as for READ0 and PARAM.

Fixes: c2e8c4d09a7a ("mtd: rawnand: Meson NAND controller support")
Signed-off-by: Simon Meng <ghoker51@protonmail.com>
---
 drivers/mtd/nand/raw/meson_nand.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/mtd/nand/raw/meson_nand.c b/drivers/mtd/nand/raw/meson_nand.c
index 3017b994..34295c72 100644
--- a/drivers/mtd/nand/raw/meson_nand.c
+++ b/drivers/mtd/nand/raw/meson_nand.c
@@ -851,6 +851,19 @@ static void meson_nfc_nand_cmd_function(struct mtd_info *mtd, unsigned int comma
 			nand_wait_ready(mtd);
 			nand_exit_status_op(chip);
 		}
+	} else if (command == NAND_CMD_RESET) {
+		struct meson_nfc *nfc = nand_get_controller_data(chip);
+
+		/* Allow tWB after RESET before polling the status register. */
+		meson_nfc_cmd_idle(nfc, NAND_TWB_TIME_CYCLE);
+		meson_nfc_drain_cmd(nfc);
+		if (meson_nfc_wait_cmd_finish(nfc, CMD_DRAIN_TIMEOUT_US)) {
+			dev_err(nfc->dev, "Timed out sending NAND RESET\n");
+			return;
+		}
+
+		nand_wait_ready(mtd);
+		nand_exit_status_op(chip);
 	}
 }
 

-- 
2.56.1


