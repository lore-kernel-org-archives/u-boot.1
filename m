Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82804606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 07:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ixDYfPz9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoNdfBYd
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 58A8360884;
	Thu, 17 Dec 2026 07:42:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u9ZyHuDDTcmH; Thu, 17 Dec 2026 07:42:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B0DF560B36
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797493376;
	b=Rye4kYq4e5jec+8tPnvk8ydVARmBAHEcotfuPGE+xd6YY0Vuw2euC19EIrMhCf0Ha85B
	 bwHIcIi3XbUzWwdBfMzuumfR4IOh09rNDJkLj3WMZxUyQdS6OpwcXK7y6+66PMe7gSfjf
	 vjTvCKWZKDrrnHj627DJDvUOBxPhNU/nLLlZTm5boR0n3QwHYNHUkghL1ZpPzSYEcWSpM
	 +J0o/M1GdhssuN1vH8LP/CH9nZd3vYtjAd9233UOj4tU2RHgWRrtW+3ndE2+Ke1Q3H8Iy
	 skoaFdT/1lf/19hsuc1rzA1HD95qUjYRwW8GYvP70TMV8SOuIX7bzif0cqb7tjzFhaQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797493376;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9+P4Vh5izmv8zrEAe5e5APYwlVgqq2LZVrb7y6W4c4c=;
	b=kZGIRfIEovWowi7oxmxiBnOCMwQZbNt7GEdxm/lNptV9aOMep67MqYwqji7M5d7F4UfP
	 gADlPKdYuVHbxlVBL1P2674YD8dGEQrQ+hMZ3QXMMZg22EZZ2DdCBsO5oICbTYzXboQnv
	 eTrGCGkYBYLo71B/JmnjPPGdJMC6zkkbC4cRYKIhwCoD2JBLEp4nMPq3LafRY2BhFvrvp
	 Qd48MHlSqwvpcAP7KnKqIr97xm3L+gYF4oIEiWjh/m5Dw2+T/23mIoRRLwJymnZIPvUBZ
	 jOx5my+oeN0umAB/EkonXy6c9Y76GMftuhs6m8dGDl+cYfbOJcJm+qMEY3u/P3VFyzA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoNdfBYd;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797493376;
	bh=9+P4Vh5izmv8zrEAe5e5APYwlVgqq2LZVrb7y6W4c4c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ixDYfPz9LGEiAmOlxXWUjYlLMEj3+jhmpMpdJv6yJYyy8hH80PE0XhbgwWKhgrsI+
	 uFhMP0mREwc7BprrlysyaqL+5jTi+k8PeAVBtRDLRfNQ7Rzqw/FX2fnX9yaWlD7+00
	 pRNoIIN6oqVp+nRYQofsQ/mUG8E2KDYLAmQXkG6+R436FFI55SkL1KoE9hX5INbh+t
	 1uSUL9NO4AFhgr8NqFLji0B8Cr/ee9QPrnYxYoX4NByfJxbvhq8h3BgOrdtMRbBPhm
	 i82pnnmTdTjWdPDI0uYZ0Pgil3ouYTVuRZU64UTy5SPvFd5qJPO32yYjDv0BFMO4tn
	 8YHW7Ebyh4UiQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B0DF560B36;
	Thu, 17 Dec 2026 07:42:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E8497E5C
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:42:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CEBF260B36
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:42:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uLHEUnHXatiq for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 07:42:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 377FD60884
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=RoNdfBYd
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 377FD60884
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 07:42:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id A445E4595F;
 Thu, 17 Dec 2026 07:42:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 229DA1F00936;
 Thu, 17 Dec 2026 07:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797493372;
 bh=9+P4Vh5izmv8zrEAe5e5APYwlVgqq2LZVrb7y6W4c4c=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=RoNdfBYdZaaGfAe3XYLInBE22eLokwEy2/N50YtmpYkbvh3GxDlSeFzMj3nkBDKDc
 xLpj1nxQ3J/KPL1NjzRIIofFH+MmipxLRLt5N74Cxxg/rZUT8cSp1fYpd0Mq7/SgBF
 nv+SsIYmudLrhWwQHgbaqRnUOALWBXSHz5Hbwviz1WYzD1wMR2zFnMuER9BnymXpcp
 H5fTrJfTAy9cFokz9CtYA7WyFsytdRbtRcMkaLdwNouC+ZfXAmHLSz84pinZD3+82g
 vZ/GSaPHB1OBx4fMxENqx0iPKK9UUIKMTzY5H9w2oU1jw82DdxWk87r6icBWQ0vwKc
 TGKD5lDATZjNg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] qcom: ipq9574: use the eMMC RDP433 devicetree for the
 MMC defconfig
From: Sumit Garg <sumit.garg@kernel.org>
To: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>
Cc: Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io, Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, Peng Fan <peng.fan@nxp.com>, 
 Jaehoon Chung <jh80.chung@samsung.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
In-Reply-To: <20261127-ipq-emmc-v1-1-091bd9e53665@oss.qualcomm.com>
References: <20261127-ipq-emmc-v1-1-091bd9e53665@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:12:45 +0530
Message-Id: <179749336508.26825.8903310990707531631.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=489;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZKvpz8wZeZ3kbNXsUhzZ5cnVzUfKUkjI33SH+8U3d9g=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVJ1V4yj51rtDlc7RsexS16tCrw38t7mXbXZyuPWe2V
 M61yxOud5SyMIhxMciKKbKkfv02bZvQv9pQqxM8MHNYmUCGMHBxCsBEhLkZ/qf/lXu1wq3PMe70
 7IcqDQciV0hHGFnbhu0K6jY3nFD+8jrDH77ZbBctXvNZ7ZJi7nU9fyblXve9jTExXX9Wrb76Q3B
 6Mx8A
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

> qcom_ipq9574_mmc_defconfig builds the NAND variant of RDP433
> (ipq9574-rdp433), where the sdhc_1 node stays disabled, so the eMMC
> controller is never probed. Use the eMMC variant (ipq9574-rdp433-emmc),
> which enables sdhc_1, and rename the board u-boot.dtsi to match.
> 
> Signed-off-by: Vandhiadevan Karunamoorthy <vandhiadevan.karunamoorthy@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
