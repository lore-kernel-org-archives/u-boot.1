Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24664606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 22:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=TsrcdTa8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AICag1Ue
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 74FB8406A7;
	Sat, 12 Dec 2026 22:51:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9phzEkqqcunM; Sat, 12 Dec 2026 22:51:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 925CA40682
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797115868;
	b=sCQ2+0ov3OuDR02VJ76EFFRVQ83AG7LxyqWl9PWQcFnNbeixNUMOlZOlzSPfLBeekQDm
	 DGrwLCUJK6Mpe+QfyaJR3g15UEw9bea+Ev2qsCpWlX/iGMLK/g1HRo7lY7PIj4eog0XIg
	 QydJv9ZSy6T6FFSS/zZopJyC9la3g8x2E923/6VDLSC/dDEsJ9PKq9Yt1JwfFc2cMnykZ
	 MWlQn2JVMSHeakTZ1umTQOydsby8WNF/a7IMW9GyExS5+dYwcw+e8AeTpkz2F8SKrpEci
	 OJfZl2pHDUdBUIM4NxNblUVT3cK96UeN9q6TjgHB9TuCPNjgAIPlM27YimtTvnGGMGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797115868;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=3d2k3g3txjp8FXUA9O8ktf4mnE7VOp9+b7iFM5H9CQM=;
	b=jky06/xf1M3AyLTDdgoSdgTddLbZkFnUQtDWrIIndJxmmqncMi/Y/KdXzDNlmIyuNpM/
	 y4k25Ag81Max5sUttunM37hhgiqGHB76k09ONx/q/UPAXaM50b85/Kqw9/N7+LC1D3K/O
	 rvEfo0cq7GRCYYolpmq5P/7f3nyfgRNyZekVmgbzd30g6syGC/+VzXVBU40sHKoE/O5V+
	 PRB3DytgfoQAvKoF2nii/BkHX1wRWnIZigyQFSA/g8VRItBfOce1qwJbuclQy+vxdE6ew
	 216PQbPTDMGct9OW1WV3GAfkPIqUfkT0Pv/sxgkT6Z0wrpjGSkH0SKyKcZLHNuV7umQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797115868;
	bh=3d2k3g3txjp8FXUA9O8ktf4mnE7VOp9+b7iFM5H9CQM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TsrcdTa8IPpoLIsRgKLGK+Ld2i1jlBXoQAhncL2mb1DY7KjNUE3hu43PFm4nsP7p9
	 Mot/epEARrdeVGG6GGKytlUIv/oZnm+KIqsG0Qays0j+4gtjcJ3KngOPeCzk7nG1/B
	 6pv05pA1IxdKsJAaAz+dThN1ev4RTQmNR662f90aQOS6mBPq4CYym1aJYuMCOqj2ZB
	 /Ar4Ab/d+LxoH2MXHmbZGvSJbp8s+tnguwAutcQFs+o5rpj7xHbN5ly6q/bB6EITh0
	 Pn5o0fcvoaCmM/Ql6pHioLbv9GK4CVFHvYqmQsZu3CD03PbczD7jZIBoU2NBtUeZM9
	 hM3RZQmjY6Dxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 925CA40682;
	Sat, 12 Dec 2026 22:51:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D73CF372
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 22:51:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D50136062D
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 22:51:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UbZ4dLZGt91G for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 22:51:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0FD7A605EB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=AICag1Ue
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0FD7A605EB
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 22:51:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D6DEE414ED;
 Sat, 12 Dec 2026 22:51:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BA8E1F00936;
 Sat, 12 Dec 2026 22:51:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797115865;
 bh=3d2k3g3txjp8FXUA9O8ktf4mnE7VOp9+b7iFM5H9CQM=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=AICag1UeQViMhDLadqxNXgZWMJBZcZR360XWPJLNC7sDjVj3slHHXaOG4qABOPAW5
 X63Z/2cJByym10B3vEx2JphpMegm14X/Wnx5HDfABAv0WT2y3Hh3Mzqye27B6scamc
 22ZE45dwhiSUWEdFTW3EfjkYAURt4JhZrT+IsVg23nbgDIQuFh/7p45gXNRZorQ130
 4qjZ5kqFa3VQGM5lPtUQjS/LXXmViIgLgfZjx0MaMdy1ZPeM7I1MxAIN1v4ywy8jVQ
 FDpNnXfK7JI5q1tCyyrOwTf0Oq3CBa4zfSPVhP32ZsBIcsGOQkV2HXBiioATg3hSul
 5UMLbT01WfSUQ==
Date: Sat, 12 Dec 2026 22:51:02 +0000
From: Yixun Lan <dlan@kernel.org>
To: Zixian Zeng <sycamoremoon376@gmail.com>
Cc: u-boot@lists.u-boot-project.org, u-boot-spacemit@groups.io,
 Hung-Chun Tseng <alan.tseng.cs@gmail.com>, Tom Rini <trini@konsulko.com>,
 Jerome Forissier <jerome.forissier@arm.com>,
 Huan Zhou <pericycle.cc@gmail.com>, Guodong Xu <guodong.xu@riscstar.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Julien Stephan <jstephan@baylibre.com>, Johan Jonker <jbx6244@gmail.com>,
 David Lechner <dlechner@baylibre.com>,
 Raymond Mao <raymond.mao@riscstar.com>,
 Eric Chung <eric.chung@riscstar.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Guodong Xu <guodong@riscstar.com>, E Shattow <e@freeshell.de>,
 Yao Zi <me@ziyao.cc>, Dave Klotz <DaveWK225@protonmail.com>
Subject: Re: [PATCH v4 0/2] net: add SpacemiT K1 EMAC support
Message-ID: <20261212225102-GKJ94693@kernel.org>
References: <20261129-b4-k1-emac-v4-0-3df1a62ad0bb@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261129-b4-k1-emac-v4-0-3df1a62ad0bb@gmail.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jerome Forissier,

On 14:14 Sun 29 Nov     , Zixian Zeng wrote:
> This series adds support for the Ethernet MACs integrated in
> the SpacemiT K1 SoC, which includes adding a k1_emac driver with
> MDIO and PHYLIB support for RGMII and RMII operation, enabling it
> in the k1 defconfig.
> 
> The k1_emac driver in series draws upon Vivian Wang's work [1]. To make it
> simple and working, driver which using small ring-buffers operates primarily
> on polling and only implements basic functions.
> 
> Tested on both Banana Pi F3 Ethernet ports with RTL8211F PHYs
> at 1000 Mbps full duplex, and tested command: dhcp, ping, tftp, etc.
> 
> [1]: https://lore.kernel.org/all/20250914-net-k1-emac-v12-0-65b31b398f44@iscas.ac.cn/
> 

Ping, what do you think of this version? Any chance to queue for 'next' tree?

-- 
Yixun Lan (dlan)
