Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 233FB60A2603
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 14:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TWdhCc1J;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A/3sd9zX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 036B18226D;
	Wed, 16 Dec 2026 14:05:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E_iKMc_xQPK7; Wed, 16 Dec 2026 14:05:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 56A0D82268
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797429939;
	b=GPeuk8PAp2kTOB347wexbTDaf/DDyqFyE3A96mi3x5+xEeqjbNFfiSWs9BE2QAC4izl2
	 00qlY+ZpAXj1U1iRCdUaH4NvtU+LejUFC+zjlK3Dm5DnNZjAguMrW56Tp4woi05pAikcR
	 yiJeqhYehpZERKrtYTM8+9sWvvT/7NZ0KUeZlTGdhfc6uSbmV8mLIys/3S3ePZ4bTUdpw
	 vTUhXBhOT7p8vEmk69zeH1E8AsOOJttU8u8mJVtB/77as6aqH3H7PtrBRutnOcTienWYx
	 kQUUBgqu1pdeJZG+tKDHVtAMjZoghDy1iqQqM745nAcw6J0XldjKwxOCKsekEK05fSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797429939;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=8xUUly0PhSMaHOzBFLdsU1VmwUHzSZto2wvx/Zl/mKI=;
	b=pZpI97qFQYWHnRG2HdufZZa3EUHHubYogytlhxSsjUjlD6owqg2MbAUx5vBheRNfFlxJ
	 P2bQnbTsiXNVAhvdGQR6WgPiISVxKf8FeoOg1R4m5Kf9TCLkXrCi3FjFmfS1sl8lyn4hn
	 ivubGhkQUImtzUQaa8vfTzlg4n1qUFHrh5c7b/CG/C9HBT4wlZ9JPcxSJnMBk/jJnF1Ju
	 56ROu+KrJmMHMSDw5/yj50WaFVGU2LDW5nA5PqygZHgG5d0cLf/o9zK2ArKE1FOtUtWqn
	 2bsHAiLtfMj2YSTN7XgMCLU35OSj0g5hcdEoQe8FkGh9cixtLnlVtRjNbVWiPsLyHcg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797429939;
	bh=8xUUly0PhSMaHOzBFLdsU1VmwUHzSZto2wvx/Zl/mKI=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TWdhCc1JPhZhb+5lEy7JLQBu20hKHuhFgk0lKaiwr7+0fqyKWO/pbkFS4KcfL1QP4
	 /EVHARzxmbZGDCHMu3heTQ7k9b058VnYk6AVMjM2MzF5ZCeTT2H4p21BnURMBWJHPA
	 kFfZCB7SeAk4u+hz6n6gpZmH+lfzjWEUlS34inmdwv3kc7B9RqkCXAdr6k2Ljaxqu/
	 WWXg2OfQWfY29gk4HFvh2rZxnkMCuH43KhykFpyklhqC3/o7p43qtRhqhEaIowhfmh
	 eSHoPryYvAFFnqnDoL/oApHUb4ZCf5NLX6qW30fFOUdiUcsuH3DCJ7IID+PkGhatzg
	 UuUqlf5fUD5XQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 56A0D82268;
	Wed, 16 Dec 2026 14:05:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 04A2F372
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DF7626088B
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3DAW4e_6OxxY for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 14:05:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4779860809
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=A/3sd9zX
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4779860809
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 14:05:36 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5D43A45B26;
 Wed, 16 Dec 2026 14:05:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0D7F1F01562;
 Wed, 16 Dec 2026 14:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797429936;
 bh=8xUUly0PhSMaHOzBFLdsU1VmwUHzSZto2wvx/Zl/mKI=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=A/3sd9zX8W4+BDTITUjBFpZPwbH0pVFzrrN97zVW44XHKVR26XFkKUfwsSqVZTDrD
 nFKoYDkBIJo4TqH5Y9pzNqItGgrQzbPnyoitTqCjk9qqDP3uqLZAzkCAdlQ5KJmAMB
 /q9VrD+EwvW99cA68s8oW0szFjRfNaSLNPm+JRX1Z/j4dKslSzvwZx4rAxuxNbw/IN
 sIPXctoMz9KhgRzS+dmzBNEqn9G2QC9XMaHJHy0Wl2naSK0K1XuaNon90tJjMuk8rd
 wIETH/UiKccR8CwmtuAS2c3XINFmmqlOW6ODqrIzn4ElmDR19H6YVPKTKkgo9DU4+Y
 wmrhEZLHuc1cw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 9/9] configs: add shikra defconfig, MAINTAINERS and
 doc for IQS board
From: Sumit Garg <sumit.garg@kernel.org>
To: Aswin Murugan <aswin.murugan@oss.qualcomm.com>
Cc: casey.connolly@linaro.org, neil.armstrong@linaro.org, 
 sumit.garg@kernel.org, trini@konsulko.com, lukma@nabladev.com, 
 marek.vasut+usb@mailbox.org, balaji.selvanathan@oss.qualcomm.com, 
 Michael.Srba@seznam.cz, quentin.schulz@cherry.de, nikroks@mainlining.org, 
 jbx6244@gmail.com, u-boot-qcom@groups.io, u-boot@lists.u-boot-project.org
In-Reply-To: <20261207120226.3658324-10-aswin.murugan@oss.qualcomm.com>
References: <20261207120226.3658324-1-aswin.murugan@oss.qualcomm.com>
 <20261207120226.3658324-10-aswin.murugan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:34:35 +0530
Message-Id: <179742987546.2855751.4692699997383151639.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=369;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=cQSWuV0NuWTqZ+cl4X8CXxdhHzZQGQuSaP6KjlIn2nY=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVZjXyetubSm0q9Nq/8+GXl0k8IVrqP1/skntsvIBZa
 Wn+qeB1HaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjARNR+G/7VnlMRUznjcd9ny
 fatRdbGa+VdfUzamJRJr7aZujBf6cZeR4fi63vUGrQm8fcZxrX+X6CT8k/7dv0/guuKemNd682f
 MYgAA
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Introduce a defconfig for Shikra IQS board, add the corresponding
> MAINTAINERS entry, and document the board in dragonwing.rst, folded
> into a single patch per review feedback.
> 
> Signed-off-by: Aswin Murugan <aswin.murugan@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
