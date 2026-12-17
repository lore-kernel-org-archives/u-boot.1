Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3058606A31D
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 13:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=axqcqT1f;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdEdUqBy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BE73041159;
	Thu, 17 Dec 2026 13:33:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B-8rtiph3l_c; Thu, 17 Dec 2026 13:33:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 196EE411BA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797514413;
	b=e+qO/HREjnsH1LGR1G3uKzBsUsDMnxDXsAU9phkXMXBabqFAa/1ADiJ9ej3uChk5eXte
	 0UpQTZjTcR6nOtlb2MJIKZgGEqtaiW7MbCLE7BTJ5w68UOIqV0sJxOgRbhmf30DQ3yLC7
	 Zj8HQAQ7/pLnKwMC9GWuERwJrQpkg+YlV67KnIl4M6zD6aQPFy8oSTOVwIHsd3ummchHH
	 txk7WuQl74E3x6tJANzm1VQrH9nTg5p/kE2H31NaMlRqJIVV/n1+Bsnl9In2pike5UKyj
	 K2pVdosaX0OkNqUN8rzSrzQm7EfmQfo+SHQr5DZaA/+hbJbcJYkmHng0R/iL1u2fafw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797514413;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=KUD5/jPKoyPrQZ8D2b3RTHL4yjkx4DuG5I420KGTmTs=;
	b=T/w/4x/cjV0BsMPZ95DQCp3VO6OI553NitECyUHxRBxNXFENy7zaj/fT8fKmI3Oq+UGY
	 WsAHqCu+GBLA4NK/R54GLHcJSpQcOtIekSjYmChhQVGCVwTZjrM05X4SMzu5YPDDftBlh
	 HG/vCMd4FQqgz4sWHXxACZpVO9crSheDuDp3AAkLWMiSXfbYg/yiW+R0ApnwPSQMF0qHT
	 q7oKEMySn10UZeTXphEAj5DHm55EFOYx22LvUo8+VVNZLe3Ub8GWSu5P111PXL8lVWGby
	 OJhd6bXs/KXPtgzkicjY9Dp5K4ENcd9XXHiABqIg8te3dMaBO39c+w98nOE6HFt3TRQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797514413;
	bh=KUD5/jPKoyPrQZ8D2b3RTHL4yjkx4DuG5I420KGTmTs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=axqcqT1fPiEOhdDi7K3QfDG4AYRi34UgpzN+7QtqmhyU3/QR/JrGkQX+qqYnlrY2M
	 bdd/0INPNKyx6xFSXiqUWebCIWIS9440YbN8Mrf3olQzyLh55xaEs7IxiSYIBLPapX
	 VJpG/0JILoIaezZfWvSJeFJ0yskTD4oJTeGuVt7+qTYRxPHj26FxXantQB/PXQ6Fuf
	 MykUk+TDO6mX+t6rq2SBFwq9HmrtOwX0/5rjTxn8Tor3dAfYZlDl0QoCImjqWnNFk9
	 Q0WZIysEtmTY9zrgQY9REL6cY+UIe5dhGy+FwCs54+gyguAIQR2GiitWcuvRI6gx/F
	 IEmjPaqzGdZbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 196EE411BA;
	Thu, 17 Dec 2026 13:33:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DD8F21836
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:03:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CF71B60B49
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:03:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5XCWJdHhTTdI for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 11:03:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 18B30605F7
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org;
 envelope-from=devnull+me.fromdisposition.org@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=DdEdUqBy
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 18B30605F7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 11:03:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 425B945928;
 Thu, 17 Dec 2026 11:03:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 78F2D1F01566;
 Thu, 17 Dec 2026 11:03:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797505397;
 bh=KUD5/jPKoyPrQZ8D2b3RTHL4yjkx4DuG5I420KGTmTs=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=DdEdUqByEs3aQKEM4ITQYyDDOse4M2EO+8YUF5jaD8uQ5hffS4AeDzvYWkZO8w8cY
 bgu5j9S+lQ1OfP6nqngcKSPZIPT9T4Aw5zHIqsvUPiglxBQpJVoCw3V5DZxLeMGH4b
 ThBBiufcugpA90j40fPTqGyzhk8lj0o39vYLgKaWnjGNp6XARE7CpimgIPQ9CGK/Lo
 l5RnoLNSaFujpksvsFQ/00eK18bGIPytWugpZeES7pWaLzHcIXg33ANPL0c14Lfv4f
 XHEDkjCo1R4DnCuvq8tYQqp/4aXTG59cEOwbdAoWip2d1ZNjqDwyeGn1YvVhTkKsRd
 r0c0xC/Dz4A9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 0610C54BE5;
 Thu, 17 Dec 2026 11:03:16 +0000 (UTC)
From: Demeter Barna via B4 Relay <devnull+me.fromdisposition.org@kernel.org>
Date: Thu, 17 Dec 2026 11:03:12 +0000
Subject: [PATCH v2 5/8] iommu: qcom-hyp-smmu: Add SM8350 compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-sm8350-support-v2-5-a373a674ff46@fromdisposition.org>
References: <20261217-sm8350-support-v2-0-a373a674ff46@fromdisposition.org>
In-Reply-To: <20261217-sm8350-support-v2-0-a373a674ff46@fromdisposition.org>
To: Sumit Garg <sumit.garg@kernel.org>, u-boot@lists.u-boot-project.org, 
 u-boot-qcom@groups.io
Cc: Tom Rini <trini@konsulko.com>, Lukasz Majewski <lukma@nabladev.com>, 
 Casey Connolly <casey.connolly@linaro.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Balaji Selvanathan <balaji.selvanathan@oss.qualcomm.com>, 
 Biswapriyo Nath <nathbappai@gmail.com>, 
 Vitalii Skorkin <nikroks@mainlining.org>, 
 Erikas Bitovtas <xerikasxx@gmail.com>, Johan Jonker <jbx6244@gmail.com>, 
 Petr Hodina <petr.hodina@protonmail.com>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Jaehoon Chung <jh80.chung@samsung.com>, Peng Fan <peng.fan@nxp.com>, 
 Federico Amedeo Izzo <federico@izzo.pro>, 
 Michael Srba <Michael.Srba@seznam.cz>, 
 Quentin Schulz <quentin.schulz@cherry.de>, David Heidelberg <david@ixit.cz>, 
 Linus Walleij <linusw@kernel.org>, Demeter Barna <me@fromdisposition.org>, 
 Sumit Garg <sumit.garg@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797505403; l=857;
 i=me@fromdisposition.org; s=20261012; h=from:subject:message-id;
 bh=TTnaEIrxhwS9m2aGYvYRJEYQVvuwrQXFhf2VmKrCpQE=;
 b=FsLorSLX007SsMpmjcBiXT9KWG/PxAcrUz0x490S1WYsMcQJhgtsXdfAif+C8/T9Mr+IaTDDB
 b/6HBhniv8JACxj/AWwQND6RiFY1pnRRN3Xe7yUHIOdoRYHuRYCCaEg
X-Developer-Key: i=me@fromdisposition.org; a=ed25519;
 pk=S0QFlGq1BQEaAtPPdAH8YKEOXMeRuSkTgctXuvtU+1Y=
X-Endpoint-Received: by B4 Relay for me@fromdisposition.org/20261012 with
 auth_id=1163
X-Original-From: Demeter Barna <me@fromdisposition.org>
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
Reply-To: me@fromdisposition.org
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Demeter Barna <me@fromdisposition.org>

sm8350.dtsi describes the apps SMMU as "qcom,sm8350-smmu-500",
"arm,mmu-500", which nothing matches, so every device with iommus fails
to probe.

Signed-off-by: Demeter Barna <me@fromdisposition.org>
Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
---
 drivers/iommu/qcom-hyp-smmu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iommu/qcom-hyp-smmu.c b/drivers/iommu/qcom-hyp-smmu.c
index 5b37c21f..bafc34fc 100644
--- a/drivers/iommu/qcom-hyp-smmu.c
+++ b/drivers/iommu/qcom-hyp-smmu.c
@@ -392,6 +392,7 @@ static const struct udevice_id qcom_smmu500_ids[] = {
 	{ .compatible = "qcom,sc7280-smmu-500" },
 	{ .compatible = "qcom,sdm845-smmu-500" },
 	{ .compatible = "qcom,sm6350-smmu-500" },
+	{ .compatible = "qcom,sm8350-smmu-500" },
 	{ .compatible = "qcom,smmu-500", },
 	{ /* sentinel */ }
 };

-- 
2.53.0


