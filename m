Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D38606A32F
	for <u-boot@archiver.kernel.org>; Sun, 20 Dec 2026 01:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=QyFvFk+G;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QLuMgRiC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 410A381237;
	Sun, 20 Dec 2026 01:42:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0orua07zUFqv; Sun, 20 Dec 2026 01:42:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 527EE81239
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797730976;
	b=gcqpQrLYUHY78IZDza/+8bq3hOazJZQmTyl42ws087WMCI98lytzjLYnyKjnS9uTE9Sv
	 eyM9VIjj8cyYgSe4+w/9zd9GVCdLIu0DArp4fjUyDFLF5TeuO1KMzusrV7u4fV0Ms5KtF
	 yk54mqdUCL+4mbEcLMIFdRnBtKMwoSpPjMLqCNi+Jl6WpT22Q42j13SALipUeV7fhPKaY
	 606KMe7KI1nQg3UzAxNXjO/KjACX2U/H8Fd2fr+2OaA37/qsNRfJXuNyMgOhN+kgjRLZi
	 KbgZ+NeF9ZTcLiWINyBdGCRYe9p1K7R4JBAPykYQp7nFeN6/Y0/jFhPR2l3BkUH+Aww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797730976;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=coduVhyURb0Jtfo3ETA4Z/ZCzD09RPxO6FfAnR2kqGs=;
	b=M3bjJSqmhFMFTrBGmzseH+BKXjFj8fhAK06togf8AJFPkb+GZMKkELIvJr8ciXe2GM/4
	 dQGCKv3Ci+w1tBhxteZKx6vZUaYBHd229ZL3Pvy+DheUVlFdaNyAwBzLvMe0UzNUG+kCV
	 v+H3ZGP/lKtQIVlMS/2HQpeyVKzGcarx1iYBNmWzs7k9HqBRniRZbzkZakEqfXk64l1AJ
	 1xw/PPdDDFvx/PjblWAchSTf6rmULq4RI08oMKBSJL6tvs9q56rI0KfDz2xXi4WwVBSR4
	 orqGiKXwZAHbVoBi6o29FETqoOlHoeU/jAx74LXaoaO0GvqpYUH0r0Vj8VKXTmbPFKw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797730976;
	bh=coduVhyURb0Jtfo3ETA4Z/ZCzD09RPxO6FfAnR2kqGs=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=QyFvFk+GCKa6idSUgz1al5YuS512kTjWsvngchURZbsDKNOT8aGh7TmQ0hhLYz9uz
	 MtFi3MesjfL0iWKnd+q/aWkB8SjPc/HB0cEtTbVQbuwG4pJA0aoQJznf7LofN8EkWF
	 iVP9OmO87O3JHvtNpJuzRAcAaD6mLBOxtFgmQ6T5AnJx8UKnOOjbouYH9y37KbDudJ
	 YCOEMMuOdecpmVNy3HvGkvaILFf+bpaATJAQ1BrPo0DGjzke7KvIhpc7/OFLznFDq4
	 ACvXTzLkryvQL/NxearGIA/mNPsHm/teavjRrvpO3jVRFm9VYjkUB2jHivDpbAggiH
	 GLuwTJ40bacZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 527EE81239;
	Sun, 20 Dec 2026 01:42:56 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 80EDFE4E
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 01:42:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 66A0440B25
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 01:42:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YZ3mvHLHuZL9 for <u-boot@lists.u-boot-project.org>;
 Sun, 20 Dec 2026 01:42:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8B60240A99
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102d; helo=mail-pj1-x102d.google.com;
 envelope-from=briansune@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=QLuMgRiC
Received: from mail-pj1-x102d.google.com (mail-pj1-x102d.google.com
 [IPv6:2607:f8b0:4864:20::102d])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8B60240A99
 for <u-boot@lists.u-boot-project.org>; Sun, 20 Dec 2026 01:42:54 +0000 (UTC)
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b9c5e97dbfso297218a91.0
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 17:42:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797730973; x=1798335773;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=coduVhyURb0Jtfo3ETA4Z/ZCzD09RPxO6FfAnR2kqGs=;
 b=QLuMgRiCtfBD8ciuTsb4q1kCfm+QiBGxMHZkcY7rB0Y/F0h4B9tN+cbdsBDmxFLa6i
 mUlF/i+kPp/QIQAnlbbDofI/5Vp4Ek+pCWzigZav6oG/74Ria0pdDtUy7byw/n5kuUnu
 dpFRozXCfJ51E9A5uPE6ZJJpUZfiVlHIDJipbmhnKn2m2Hst36TVHClsx40yCHgx4tzp
 gX2GatpY6I9tFBnNnfKNoTcHC/35H+uvADEqFazE5x8M8mlzWJtlZ5sdkIBaBFPNJS+t
 n4tBXqgr/jnKm0y0zBgPNV/nqVJgl7PmPTTznVGV5qpzUorCfOXFEJBvBYXqW0UdxETB
 AkeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797730973; x=1798335773;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=coduVhyURb0Jtfo3ETA4Z/ZCzD09RPxO6FfAnR2kqGs=;
 b=0AYG2nfHO9FwnYGX6zAAX7ckJy+REEcbEfAnZjFNeYbFeorWCWgZiqKA2DHus/CGu5
 S85jQgzhqS5p568MHitWWu//9tLDSazJEEThV4+6Wjo4puWzeDvX0iKkwwQVq7dPwFAf
 nPICBetaOgMgvMyfG0+SZS8vRzU3/SwbfN6YUUoMvkMRhy01qzg5tKFxWXbn7pJQ7g1V
 1/D9EHME238sz44+qgCpMNjt9vRLYJ7/g1xOLovRWfhvURCjBati9EckNEKNoiS52cVA
 UhCZaLQEZobgsDYlyBxwIlIzCUfs91ZUVZVAr3bX1v+ajXHzQtEwABxJJo311cIMvkIJ
 /ZZQ==
X-Gm-Message-State: AB4q+uFJjMIwVirp2hwnw63g9oOyfRZLxgdqp+GXkXGyjp0UdDPGr45h
 zvydtNs1R7gR73CU81+znBH7cDwYVHJNsHErMYJ/GrLF6hSYve4kIc/trgXUTEKL
X-Gm-Gg: AZFdTZcvxLr0xKCnn2h2/xHjAQQkhjwdKQFpc5C8/NfaaYA6DdRePMQE/vhdgJ76vik
 Cm+zo8O0M3Fv42aoESrv96+iIiM19HRePbYtEh8oiEIy0UTYPQmb5WIKyYy5tPUzKrk8R51MLye
 2Q3A0aIGC+o9K6Lz/Mi9EaPbiTpszCpRghVD21UO+p6w7Z7/MNe/7paTTLL8F5Xjw0tDFfVYX1H
 g8RYZsC9OeurCvS0PsrM8yWlw7YEweohlIH6w9wRisVyoiGWYUWp7xMqm1XMW8hGSOPkJtso5/k
 j+R1EHOcVJM0TKcWtZcuRudFb1F5u0qGIydIjXeVTjqBpB58mIoB0Nzeo3fAK9wtzSUbW7snL87
 d99+4AiUKfkCBu1MK17l9w3qQXknlM3OmUvgCYqB7e6g5uuXky1sl3qVquXLof+zCoMQhckzna7
 5RochGRqrhgeNMY2Ojh1wnTajYPEXM5ljfTSm8gNMYevnsLAIYU4u3Dq0fWLnRPMnjPykij4yCv
 DIz9wxGNgosiT7VggCJPQcdIlA8QmgroJ2evHtgAY4XGm74vhX7NiNLuBbyLjeVAe2lZoU83QzR
 HHgwFNuffyHBmnIioM/9VJ+Tt1GPW/URXYOiHQxLbWbUMXdIV2xlLYgaEhyoDjOfH5Pb1ueK
X-Received: by 2002:a17:90b:510c:b0:3b3:fc1f:a5ba with SMTP id
 98e67ed59e1d1-3b9b692172cmr2521188a91.44.1797730973554; 
 Sat, 19 Dec 2026 17:42:53 -0800 (PST)
Received: from intel-VirtualBox.. ([187.15.121.52])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9a6b5f6cfsm5818210a91.17.2026.12.19.17.42.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 17:42:53 -0800 (PST)
From: Brian Sune <briansune@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: marek.vasut+usb@mailbox.org, trini@konsulko.com,
 fabrice.gasnier@foss.st.com, alchark@flipper.net, alan.tseng.cs@gmail.com,
 briansune@gmail.com, quentin.schulz@cherry.de
Subject: [PATCH v3] usb: onboard-hub: Add WCH-CH334(x)
Date: Sun, 20 Dec 2026 09:42:45 +0800
Message-Id: <20261220014245.3872-1-briansune@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add onboard hub supplies, reset for CH334 variants with support and
compatible string for this hub.

Supplies naming follow datasheet WCH CH334 [1].

Follows exist upstream YAML DT binding at:
"dts/upstream/Bindings/usb/wch,ch334.yaml"

PID_L in datasheet only defines as "follow mode" and default is 0x91.

[1] https://www.wch-ic.com/downloads/CH334DS1_PDF.html

For reference, Linux kernel commit fa3bb5011f33 ("usb: misc:
onboard_dev: Add WCH CH334 USB2.0 Hub (1a86:8091)").

Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
Reviewed-by: Marek Vasut <marek.vasut+usb@mailbox.org>

Signed-off-by: Brian Sune <briansune@gmail.com>
---
Changes for v2:
- Fix subject tags
Changes for v3:
- Fix message body and typo

 common/usb_onboard_hub.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/common/usb_onboard_hub.c b/common/usb_onboard_hub.c
index b94101be810..f397e0deb91 100644
--- a/common/usb_onboard_hub.c
+++ b/common/usb_onboard_hub.c
@@ -296,6 +296,12 @@ static const struct onboard_hub_data usbhx3_data = {
 	.supply_names = { "vdd-supply", "vdd2-supply" },
 };
 
+static const struct onboard_hub_data wch_ch334_data = {
+	.reset_us = 14000,
+	.num_supplies = 2,
+	.supply_names = { "vdd33-supply", "v5-supply" },
+};
+
 static const struct onboard_hub_data vialab_vl817_data = {
 	.reset_us = 10,
 	.num_supplies = 1,
@@ -333,6 +339,9 @@ static const struct udevice_id usb_onboard_hub_ids[] = {
 	}, {
 		.compatible = "usb4b4,6506",	/* Cypress HX3 USB 2.0 */
 		.data = (ulong)&usbhx3_data,
+	}, {
+		.compatible = "usb1a86,8091",	/* WCH CH334 USB 2.0 */
+		.data = (ulong)&wch_ch334_data,
 	},
 	{ /* sentinel */ }
 };
-- 
2.34.1

