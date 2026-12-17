Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0350C606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:24:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=lfcPNVq+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTn/BRsX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CEF7B40C35;
	Thu, 17 Dec 2026 08:24:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6dmSWQwYLMgX; Thu, 17 Dec 2026 08:24:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 298A040C00
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797495844;
	b=B1SlNff67sn/SgGw43aoABttp3m3LowJ0Dz9XztvSfhVzQwgvO0L+kzjGI7z5DULDNfK
	 DLjdFL7GU3y4YHHrlPR2h0fhNZMF2PcHw8fVM0VztFQmJUk1JS9cJ9mMN55ujPyQ6OcHn
	 vA88PL2JFtcX/QAn0fFx2vhzLwKMolJl70zQRkQizqwRl1zIzq1YvppsLRv6qPg19vdsT
	 pF8PBmJqbVfN9Xeq3cK8SjNaq4dbyEs5GembTNBJc4xShYpUFlg8LSoqbT9801poccPCX
	 voiK1+piQpI2O6IrboGTwjYzYUdiPugeKqD1R19TvJt75WtjnypBO5PQe91YlL+q0kw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797495844;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=DMxqFsOWAIExbqUdMhF0grVsrOLsw4nBfHg2AeQj9E4=;
	b=tOU/BNUg55mCwIpAMnm9wm2h8P7N23GGfmgC1KMvdULI5Kq7Zax2a+wXY3LO+dC6mYi+
	 c14+9wp/FskNeu52xmeGtswbwrw5VfplBwDHQQlneMw2oO6OeIslgXzilqIfI4903HlAs
	 2AnnTU+8AL+/2quiCfTopOx7oezE5sdJ6Yu7i1Wd3xDLPG9tJzbFUsnCblQRFEiPHj5a3
	 hPyHmxpZbmNV1+F/G9XJrOcFPyg2MB0Dv6eGODun1kgd/gxmpjahDRy/TFhirxSXGn35b
	 AR9N5sNdFvzJnOa9CQUbmApSYnrEU4kAVb1z0oYyasii+A/+X5xQA3nk91P2T67AIig==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797495844;
	bh=DMxqFsOWAIExbqUdMhF0grVsrOLsw4nBfHg2AeQj9E4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lfcPNVq+qsIlkIoQhZMJGcQe3ZQXh9qWir9WLWLiXFg7Z7TvFaMvQU5ijo3I3MXeb
	 Q+zA6BkaWVQf/MEWjyfdLTA56ahXN1PyVJjiiH/7055LMpta7L/kfOMjwbchJHq9Hr
	 0zr+f0ukARPi+MdiA+yFFiorXugVT39D4rYt+5gItOrd+OmHgUGELgWHiZ/u0OXoiv
	 CwOAr2d7N3PFC6ClJVPArkYRKqo3qfP+A6ZgYU4DPVSOlDOr7/dNX1IjyzpSH2dJdU
	 jW8U/57w5XJmR086pzoiMhAiSQKsqCS1Lcv52DUqDYC6TZjJXYRY+2kgG6UP5S/Y/Z
	 E3qxCQCSAnvbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 298A040C00;
	Thu, 17 Dec 2026 08:24:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C48BE5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:24:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5986D820DC
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:24:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kTFG6JoTj84t for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:24:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BB9D0820C2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=hTn/BRsX
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BB9D0820C2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:23:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 0C8E24097D;
 Thu, 17 Dec 2026 08:23:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50B321F00936;
 Thu, 17 Dec 2026 08:23:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797495838;
 bh=DMxqFsOWAIExbqUdMhF0grVsrOLsw4nBfHg2AeQj9E4=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=hTn/BRsXYfQKFl8s5R9/27mwi038xRRnRC+G+5gX9MDKAnBuERJ6atwp2KFKM46PF
 5suPZiwETziEIcgJsauY/IUwVgy2xtkytKdYxnr/mtkJhbc9JMmaFDw5dayhQv1QAS
 srYyk+pidBeu16+YW4+8U4aewAXkJ5HtMXgoatlEkoELUEZzi7VqrGzhX1Z1TnLvxK
 UyAgqf2YbpvZDo4TjEidEMsZbbxWyA5lunfDZGlJg/gzJ3FGrPq456hFv0OJ2gttPb
 A5DU09cQj+jPPzHsLXm3v8it21L7PishdsY0MiD2WIDFbxxXrs9aBZiK86LqaJ7DrC
 zeB5aDXnGv7Mg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 5/6] power: domain: add the Qualcomm RPM power
 domain driver
From: Sumit Garg <sumit.garg@kernel.org>
To: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Stephan Gerhold <stephan.gerhold@linaro.org>
In-Reply-To: <20261214-qcom-rpm-glink-v3-5-30ae1820a81f@oss.qualcomm.com>
References: <20261214-qcom-rpm-glink-v3-0-30ae1820a81f@oss.qualcomm.com>
 <20261214-qcom-rpm-glink-v3-5-30ae1820a81f@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:53:30 +0530
Message-Id: <179749581017.26825.566506986376101457.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=720;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=PBHVSjJBeN0DrKkmJhzH5aYxnlbgEOm32ix3gwRjnhs=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV53DysJa8vvRXzctE6ZjPmQYhX4/fruwGHNbzzxs88
 Nix9HhIRykLgxgXg6yYIkvq12/Ttgn9qw21OsEDM4eVCWQIAxenAEyEYRMjw4XdP/tf3p31f5bG
 B7ZnG5LFxV3mFjY3GCSaXJh45unFGxcZ/jtqPhK+/ua5xML1+Yc7FFhn+Vx/rnB1xftzMyzPXd2
 n/YwRAA==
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

> Add a power domain driver for the CX/MX rails of RPM-based SoCs, with
> the QCM2290 and Shikra tables of Linux's rpmpd.
> 
> Powering on sends only the "swen" enable vote, like Linux's
> rpmpd_power_on() without a performance state, so the level voted by
> the boot firmware stays. Powering off keeps the vote: dropping CX or MX
> before the kernel starts would take the buses down. Without a usable
> RPM link the probe fails with -ENODEV and consumers carry on as before.
> 
> Tested-by: Biswapriyo Nath <nathbappai@gmail.com>
> Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
