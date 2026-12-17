Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47EA9606A32D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=jhhf5tcm;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dQ3AfxDe
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2029260650;
	Thu, 17 Dec 2026 08:29:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RE9Dnz7dbTBy; Thu, 17 Dec 2026 08:29:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5D3BA60BB6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797496159;
	b=igbRLU8J6yxBsgltY+vwoT0R+lud5lOsgC6qFBORLW773v1uL93fVmERt5mx1ra6yE2O
	 TXtWk+xX/IxLGjFM9QjPclpwBz99pinkPtAoDxwe75LrmyNXS7a8fewgnwsxD7E3rYlRF
	 VFd6T8Zgo6SFy52nZT6F04+f5lAaAEyFevTLjy/s0VO31awOZBhWwC6DC8s+ukCTjLMVA
	 dlq7S2Xjxech8qSKq1T+b0mf+2Mdtun+rs82+7hZ4v27MHXM2TAuZaXkTWrGlYUFnDA2u
	 KRCHwBJ6fc0WKK26LXuSQR7itczTCy1lFMYga6B0xVaLkHt2daicOcUJbYPhgYqDEJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797496159;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=6aWZdNM7LES7O4ae/e9v3KuvGpu5gHSN5OX3NeqwIHQ=;
	b=IC59RsF2cj2vTl6g7cVnaebAB0szxofzQYPhItkWi8tSqXv3qr6O2bfZ3tOX0xbRvfTl
	 LXzhSG7RAnpHGHO5qk+ZYYP2GEjfrQVQRMWc0I4Q3gAtDRPaIO+F4I9e0T29qEckNqcZ3
	 bXte+qaEl/r0waKjRBGvesnuChItq+K3DFlXiFp3TiblJyLmeIleC0TgTtlDqcDpbO0lC
	 kz3Bb8vvwhGQ42cA1gjv/crdGRhMutZUAHBDORJFy3/Vt2gn6FrPLFG3fwE5DpVmYMiPa
	 I9HWNoInUdBaUNY5wVJqG3U0x+aakMRQdbmRmFlYhDKcMa/mBwvnpTNyxWNzJIqCZ6w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797496159;
	bh=6aWZdNM7LES7O4ae/e9v3KuvGpu5gHSN5OX3NeqwIHQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jhhf5tcmzD8ScNjSL94n5x1Wngozj10jhARA0uL6d2vlgksdpQmoaH7FK3v0EcTT8
	 bJoIU4cCKgrpGIb3VLGgzhmKJXTfqHPdCwdAWQnee8WYY3qqe3DO5yJC1FNALe6IoH
	 7YlOtTajnK2ITw8FPA8OhHyANR1i3mW6p6hC0ItxOFCkD3qtFiCS8/po578tNeijkQ
	 MRa/CUJbKGqP5jEiR8oZeQr2rFoUQrXZO9xKqM6+gAL7G1jUyMPWfWHbIMxYn2GXTh
	 S0OMv40Gsrh6EmqmXcSimy7Jns5V7P3Dnyu7k0XL9FoZv5E737qFYi0t9BnEuf4KYD
	 tIn1uVUuB2y6Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5D3BA60BB6;
	Thu, 17 Dec 2026 08:29:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 00D9B75E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:29:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id DB0AD40231
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:29:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bEAAvRC3R6vv for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:29:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1CB25400BA
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=dQ3AfxDe
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1CB25400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:29:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B809D62058;
 Thu, 17 Dec 2026 08:29:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36C271F00936;
 Thu, 17 Dec 2026 08:29:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797496155;
 bh=6aWZdNM7LES7O4ae/e9v3KuvGpu5gHSN5OX3NeqwIHQ=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=dQ3AfxDemBIh4fwj8fdK7FSQZ3Q0ZLCcl7gTXKGQ9EO9JbDTU9q6EtW4p2Qn4pEzv
 SNNB2kalPkOnqhGmzCKVgXH82uGM16rdegHQ5GCU+4JOWveZnIDMdhGzEefN/NufvU
 jMgnWR8UJ39CD+ZkXx2Mr+zVXL8GDMbtNRhU864QaMz/5jJNsOwVfaS/xX9j3hNhuO
 QcaXJ7aZkpuT/24BGl3x1qY4UG6yHh4/GbPQ9ZDEzkOR5Ei8yFPOsFRqdogc+VJTsa
 JCYUj9yB0+jDBhOT+ILnokgzaYw9WoXM89rEjPDpDRvzPipDiKFmMp7+eSB6XDCJeg
 VjqcfDRYFZmuQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v12 4/7] soc: qcom: Allow RPMh to be built without
 Command DB
From: Sumit Garg <sumit.garg@kernel.org>
To: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>
Cc: u-boot@lists.u-boot-project.org, Sumit Garg <sumit.garg@kernel.org>, 
 u-boot-qcom@groups.io, 
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Johan Jonker <jbx6244@gmail.com>, 
 Tien Fong Chee <tien.fong.chee@altera.com>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>, 
 Simon Glass <sjg@chromium.org>, 
 Hongyang Zhao <hongyang.zhao@thundersoft.com>, 
 Linus Walleij <linusw@kernel.org>
In-Reply-To: <20261202-snagboot-v12-4-ecff58506766@oss.qualcomm.com>
References: <20261202-snagboot-v12-0-ecff58506766@oss.qualcomm.com>
 <20261202-snagboot-v12-4-ecff58506766@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:58:44 +0530
Message-Id: <179749612461.26825.6678516124077581543.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1174;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=ppdgshYNDoN8CxJmCrwPPXP/LY7titofXpuI0cMESUA=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV5zq43z66d/ltHrGQqgUt++3SHWf/OHHIodo1kOkW9
 zO1lpqDHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjCRo3qMDNtkJim4Vchs6LjQ
 PSP8wxT3qOwTvh03v/+PDXO7eKVYJ5KR4flau8nusn191qvu3/N3ieZc5r39l2Xa0oOzuO6ZzMo
 XZAQA
X-Developer-Key: i=sumit.garg@oss.qualcomm.com; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> QCOM_RPMH depends on QCOM_COMMAND_DB, so the RPMh RSC device and the
> children it binds, such as the clock and power domain devices, are only
> built when Command DB is enabled. rpmh-rsc.c itself never calls into
> Command DB, only the RPMh users do.
> 
> In some scenarios, such as Snagboot mode, no Command DB data is
> available, so there is nothing for the driver to read. The RPMh RSC
> device and its clock children are still needed there, for example the
> rpmhcc clock used by UFS.
> 
> Remove the dependency of QCOM_RPMH on QCOM_COMMAND_DB, and add stubs
> for cmd_db_read_slave_id() and cmd_db_read_aux_data() so that the RPMh
> users still build when QCOM_COMMAND_DB is disabled.
> 
> The stubs return CMD_DB_HW_INVALID and an error pointer, and
> cmd_db_read_addr() already returns 0. The power domain, regulator and
> interconnect users therefore fail to probe with an error message,
> which is what they already do when Command DB has no data.
> 
> Signed-off-by: Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
