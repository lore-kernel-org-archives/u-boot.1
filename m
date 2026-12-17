Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B79DC606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=SaVzjRxr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VOtu7Jd0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8270160B72;
	Thu, 17 Dec 2026 08:23:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 45BqFObYBDpd; Thu, 17 Dec 2026 08:23:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C9C0260B49
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797495825;
	b=OB326vM1edMq5JL9c5F+kUCjpL8Tx9HrHZn+jgn29aAVsHRRtipJv5/rPMX/LpSGY7KO
	 Cq55nBZnf2cKaTEThw5n67GUJ7DEYZErMfOf/psOU+yA8G1TH5agzjXIlklhthkPALd/k
	 0kG3P1dS+YQEP+zOW6TG3dAM5pILhQl/+MQkn3o9LeqQEQc968zg+BTjKcFE2aZfyop4U
	 0c/snZU5ZQwL1qj6LBsbIiNi2MPJvzFLBDDeABsaz8x858pL3fQ2Fhg9O7HgvwEPoz1Jd
	 CT9K05NqZieWpcLdqcIVbJgKqR0kpRHx9od0OVDf3l2ei1+XD75VYaFlWtQu6YiCOlg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797495825;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=MxUJrqJW1mw1u0IgP6uG9G45oWdWeVw71j07WUI8FdA=;
	b=TfRiQ9Hy2ck9CMHkgWAwzXdqMPK4MwePLt9qSZ7pL14vNLMGc3sDfW/YcA0aQKey46Ur
	 0rABoYzSnPrO0OzXEnjuwwo5VX3ZZAK9RXdSONO//hHHJJLxlEVSdZtak9rRSeRhwksR2
	 k9IBDEP/D/fEimA2pDWCnSEPL6KJJzEF9H/RDuG5TOEqME9PkjQUohCkVbpQDf3Biqo81
	 UGvnhadDBM1RThsQvID53+l/eFXMzEChnwWv4HPFi/xQ9yorP5BQNT5MrWqgb8AiDABM6
	 tnpIkpW03KOVsHxW4T7hXEr7JhlIEF0o0xweiOaWcFQ3gBLuojlY+UHp3cfKFEy9dOA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797495824;
	bh=MxUJrqJW1mw1u0IgP6uG9G45oWdWeVw71j07WUI8FdA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SaVzjRxrE4efQpgX6/tPHDyXgQ70JCnkIHajiMBqSVx34kIT92iE+AeeVp9VTLLe9
	 h8Kh6xQgEFxV/KADJoGrlKtRnwhxTcYYDBBMQ0toxCPkqzf/D9y53TteErKQEkdl8q
	 yPOtBh17Tfyhj0yltSNOJ6r79y4DGdzvgobHNvzbXc3BM3hMir9m22/acH0ohZlxLT
	 OmgsXWWUe0/MQwDhxgJLkmQ08n77n/S4cbBD372ZNg6ZKxVo2FRFNbFArA5ECJODcA
	 7l75ask7f9r4Za0WMQw3yhdt//8IIrJH07AZgNVjMDiy5cmy+MOjxTUYAn3irJlyNe
	 gnpnnwROMi6pQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C9C0260B49;
	Thu, 17 Dec 2026 08:23:44 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BA447E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:23:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AC2B14042B
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:23:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nZL8_6pimvHt for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:23:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0B361400BA
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=sumit.garg@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=VOtu7Jd0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0B361400BA
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:23:42 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 04A3642481;
 Thu, 17 Dec 2026 08:23:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 458D51F00936;
 Thu, 17 Dec 2026 08:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797495821;
 bh=MxUJrqJW1mw1u0IgP6uG9G45oWdWeVw71j07WUI8FdA=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=VOtu7Jd0FdgaaU/wQp89IOMONqfTsLcdES2P6tJeRhfFcV4Z553EV3bwaep4H96oD
 BknN66eQHyLAobBUzdkpWw2SxsFuHW51aKFkF5wubrlmks4pO00SS8XZPi6GNvu0MT
 oJ29iQsykBABuUjSwuysLq2YMuVqFNHn88p4EbMGpmZxjO8oRqZqM2I0xJyDD81K7J
 4P0CwAo555QhXfMqbjL7RR+lS7uLTv/DgwWZGcBJKGcoQFSGQxsjmWpHGkZLxO6oaU
 zgNaS9tTEFDA8kwPwYPWZdfs6VEPM8QYgv+pFOuwIlnM2T22hql91S0lsjzcO/qPl+
 LsjgeiakDZayw==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/6] mailbox: add the Qualcomm APCS IPC driver
From: Sumit Garg <sumit.garg@kernel.org>
To: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Lukasz Majewski <lukma@nabladev.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Stephan Gerhold <stephan.gerhold@linaro.org>
In-Reply-To: <20261214-qcom-rpm-glink-v3-1-30ae1820a81f@oss.qualcomm.com>
References: <20261214-qcom-rpm-glink-v3-0-30ae1820a81f@oss.qualcomm.com>
 <20261214-qcom-rpm-glink-v3-1-30ae1820a81f@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:53:30 +0530
Message-Id: <179749581016.26825.8654549464651706247.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=514;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=deltHUA9JhG4ZpOWb+IXkR8f01MNbLdrRM0qd+0Svjk=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKV53As23/e8iJvm1N6o6uvxqdw2Z+rJNqSy7k31Ny7c
 PxXwVGljlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZiIgTojw3tJydvf9Y7szDKe
 nfHDWDBkpUPIx7LVUkabPRi/xWqeimVkeJG/8oLHk0mT3OUKzDIvKbHtm3Zo8qdoVkYlqe2FThf
 m8gEA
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

> The APCS IPC register is a write-only doorbell with one bit per remote
> processor. Add a mailbox driver for it, with the register offset per
> compatible as in Linux: 8 for QCM2290 and the
> qcom,msm8994-apcs-kpss-global fallback, 12 for the SDM845 APSS shared
> block.
> 
> Tested-by: Biswapriyo Nath <nathbappai@gmail.com>
> Signed-off-by: Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
