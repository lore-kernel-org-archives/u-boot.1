Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1842606A32F
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=zLMd37Jt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6XX87u0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7A0BF60B56;
	Thu, 17 Dec 2026 08:00:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nQlChsf2YNXT; Thu, 17 Dec 2026 08:00:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B8B8E60B36
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797494455;
	b=AjbnXER2N7qx6BOkIMQRJzC44/8XIdqkJdrD+PS8bJ5I3cHYFZFBuFZ7UCpneIWKKOcg
	 x+qmPvHO8F10fJh7MnxdvR1BTlohgD8KCp8t1y5d1zrVeMZorysUQdHYCW8X5zMQ3gP6z
	 xkpdmKWA7IBums9ekjrig3JMMw6QWD7+q5g8UfcbfMvDT6x/0YqdlOTGnIixqaVbK0liB
	 YVoL5LbrUDJFoHmgWSINgHUM6a9mYqaR2at2BHTqpDAHRlDcdSJ9w+kppYxrSu4X+12Ye
	 f5kIsAbId/uHyoEIBe4ZyAWMNJcxvN8BGyzo68JKqorHwzTLd0rnDx6cOtoEAo889xg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797494455;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=tk1vMQYeUYAk18ax55Tn2BrLMv349E9yRBxH9WcjzS0=;
	b=QlbwEkv4JGKeHHbquTTSiXOtaxRWJbn7V5oMt65+SH3AhL0VPxatSRQ+ZkhbZGgEAM7z
	 VvrqLoGwta/opDH5mFblAGytiBxCkBvAiiGlMqxvAV/zpKkTn0H5sx09ZJW/SZ2Wf5yld
	 BNt8m+mGU3avgv2+QTW7ark+9lIZhzZlflfTN5a0K4y4D/TeO5sLGuq00Y8wM4fm+gf7R
	 bb40yO1nmAJz74QuWP6ozieIA6gTj9B2c9TL4bJCwowOknw4kTzP+M5YVWLd4q7KX3j3+
	 FV6qO6Th6tr0EVk6YWoDeDH/ltNxgLbP2YCDUWttj2YShZudBCJqiX6mUNtrnczD20g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797494455;
	bh=tk1vMQYeUYAk18ax55Tn2BrLMv349E9yRBxH9WcjzS0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=zLMd37JtK/0Oy+iv2Sz5CDWAQHK5JCukzO6pRvvU6WzQuIscnHDncbopRn+kv4OvN
	 1pF7VycIUL71AXDtKnFlg0D/fy6q7fT2ah540Y7VZ2r4RbJN9NVPXM2OYRYimUtTp9
	 bIDuGrABU+AeoGp6lvShwi18VqoCXTCeOL2kj82lWDIeDKVS4Jqy3yrhZXfICM1FdY
	 r3d+2PyB7OpEgIiVsCMLL+AvZY/3BY4ZzDD4ehURaQ5t+EUnA30CzneBPtBfyGKK3Q
	 bFkC//o62BpGx2K+AHlZpx/G54b//qQDOz1vCbYl51pdHyF7vd56QeAMUltDUE3QTb
	 YpW19dl/5Fy8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B8B8E60B36;
	Thu, 17 Dec 2026 08:00:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B59AD75E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:00:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9B52B40231
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:00:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RYsxyt2StcIm for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:00:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org DB2EE40208
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=sumit.garg@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=h6XX87u0
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DB2EE40208
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:00:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 572C644129;
 Thu, 17 Dec 2026 08:00:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE0721F00936;
 Thu, 17 Dec 2026 08:00:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797494452;
 bh=tk1vMQYeUYAk18ax55Tn2BrLMv349E9yRBxH9WcjzS0=;
 h=Subject:From:To:Cc:In-Reply-To:References:Date;
 b=h6XX87u06StDSF+DzPJ03D/5mOimGZ1df3Jr5rOgrb2b8cDGo4AXeGiTtW2tooZEx
 D+qahg7B7PP8Hds7nlP5Fzt5dTl4Ry8QuHr9Nj9bT4K0z/rDhSjhvVLCeHv43t+6ce
 gcpYbfIO62LY6k8ipzeFoukU8IVeYvd06idmcCYX7W2Q/w+zsedOLgaLPhiUQ1kR+9
 HSWg3QwMDRXUP1/ntZejit1SCusHWpqtz50yPTTFiMgIfBu2ZXq22pugwPGZ41TY5t
 oVXxi+vRqwRUOtBOW7Y17FqyjdbK0zAYXbwebX6uUNKihnD2kIuXN9yXF4zHHznTqJ
 JvT22Fx++bTUQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/3] mach-snapdragon: allow selecting the boot CPU
From: Sumit Garg <sumit.garg@kernel.org>
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: Sumit Garg <sumit.garg@kernel.org>, u-boot-qcom@groups.io, 
 u-boot@lists.u-boot-project.org, 
 Aswin Murugan <aswin.murugan@oss.qualcomm.com>, 
 Pavan Kondeti <pavan.kondeti@oss.qualcomm.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Tom Rini <trini@konsulko.com>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
In-Reply-To: <20261203-monaco-ventuno-q-v3-2-a244055e5e5d@oss.qualcomm.com>
References: <20261203-monaco-ventuno-q-v3-0-a244055e5e5d@oss.qualcomm.com>
 <20261203-monaco-ventuno-q-v3-2-a244055e5e5d@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:30:40 +0530
Message-Id: <179749444054.26825.7852167156730521485.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1258;
 i=sumit.garg@oss.qualcomm.com; h=from:subject:message-id;
 bh=SjXJkkgJpx9W0wBPX0ckFLM8h37yTIjtoUhfTiqQb0E=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLKVp62W/PR/PUdJktmGnrKAGftmmu8p/Gi34k/p/bhLv
 d4fDBO3dZSyMIhxMciKKbKkfv02bZvQv9pQqxM8MHNYmUCGMHBxCsBEltxh+O+jl/vn49GC20ve
 /X/uMF3797Hoh/9rN35SXRSu3fPBsPAyI8Pji02b+OqyumZbfZBTr+su/PXBkq/A5+4Jf9mjefO
 URfgA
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
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> On QCS8275 the Cortex-A78C cores implement pointer authentication and
> the Cortex-A55 cores do not. Linux enables the feature when its boot
> CPU has it and then refuses the CPUs that lack it, so a kernel entered
> at EL2 on a Cortex-A78C brings up four of the eight cores:
> 
>   CPU features: CPU4: Detected conflict for capability 5 ((null)), System: 1, CPU: 0
>   CPU4: failed to come online
>   smp: Brought up 1 node, 4 CPUs
> 
> The stock boot chain also enters Linux on a Cortex-A78C, but its
> hypervisor hides pointer authentication from the kernel, or its EL2
> configuration passes arm64.nopauth. U-Boot after TF-A has no
> hypervisor and does not own the command line of an EFI boot.
> 
> Add a boot0 hook that starts the selected CPU at the U-Boot entry point
> with PSCI CPU_ON and turns the entering CPU off, so Linux boots on a
> Cortex-A55. The CPU is a build-time MPIDR: the hook runs before U-Boot
> has a device tree. As a member of the boot0.h choice it excludes
> QCOM_EL2_GUNYAH_EXIT_SUPPORT; the TF-A chain has no Gunyah to exit.
> 
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@oss.qualcomm.com>
