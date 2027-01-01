Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BAF5606A31F
	for <u-boot@archiver.kernel.org>; Fri,  1 Jan 2027 20:43:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=01hL23fk;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=azBAgt61
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DE32880BCC;
	Fri,  1 Jan 2027 20:43:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yEqHPwKTAzbu; Fri,  1 Jan 2027 20:43:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org ADB1880BAA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798836234;
	b=HXfbtvZ4QvPxZ3G+aJYTUp+4smlVQSQNuVhGWZGo3ns4BJ1KlEx/CNzCCdvXBSpd2Jl1
	 r5DGb985nOVT0cOZYZIU7YLOKrTkOYeh7LTN5GmN/X0pCr393cS5Qala1DctQ7Zs3BTfi
	 C7JocWOuguY4k+BDfs82EnE1fliN/g0WIuLB4TtHT8clTXQ1DkrNtxMuy46fiVz4fdnni
	 SayDLmu7JAFceLCF09+WSE3dyfSCDWL5N/nU35hBjmo6jrkqzoKTPsXU0dXyjtMwSMI8l
	 i4tqyIIPQe49MInrouu11ddzRTXDHfW4EJFSHvENHw5v94xf1Nbq/lFNfZ2TROx+RdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798836234;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=IEEm1etlFY+4wfJ+OsRmoUdJ+1mF/HqvjCkNkjB5ESg=;
	b=qV5u+NUk7M6rw14g9/UxjWI9J7NA+FSwEhcEzpGF9qYIxNu7ondPUS7CB0kd5qdE0WZR
	 cVhd7DV0mJ8Y2JZS1y1F6NOAUt9PraAWJjTYTGWUq67X4QB4wRPx9fD9RGnVbdEslai8l
	 k42DxF9MLmXGHA21JB487UgUL3DcTON7BLNv2K9NyvyDKOBXpxFsZhoWWaO0DKoXVbmao
	 q09k0ux4+xvIaoHh97/bHriew1OD7iiYwBvdmWub6dZxmoKgTYKgGg66zSpIa/PwWmYTk
	 dQWgCK9XvlNlaJKYdd+SjylNMEAxcxqwR3ELf193YJuOhZV8+poi/me+L3kedr/uPsg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798836234;
	bh=IEEm1etlFY+4wfJ+OsRmoUdJ+1mF/HqvjCkNkjB5ESg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=01hL23fkCu90KrO/rOwLDEeLH1gxjNPCNods7ItcvZ4HlUacW5/YQEal2gn6LgE2B
	 yQHAPvudCpMtfVsWI6T01fyxfPvoOjzESpCGDwuiLcc8NzdKN1IxK3UtxqGdQ88AHe
	 LewzZJVKP3VBHFqcA5FL3vNatgy2NRDtDzKAvFwTPoidV5+w28IbVob7Olxt68jioF
	 uM775B4MqB+XpcqKNRMlkfypWqQ05HhShZC8jBO4Pd5p/RN+iKkIsf6DIYTmR3Iv8Z
	 c1MvEtVfd51rqy/40SZqfSxNS1YIrs81PXux3cksoYL7rq0RqdRLHJ7lC2sFprXEUX
	 V/VnQpoZBaI0A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id ADB1880BAA;
	Fri,  1 Jan 2027 20:43:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D773A106
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 20:43:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C92246074F
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 20:43:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UfYWFOxq0-E2 for <u-boot@lists.u-boot-project.org>;
 Fri,  1 Jan 2027 20:43:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7279360606
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=185.125.188.121
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.125.188.121;
 helo=smtp-relay-canonical-1.canonical.com;
 envelope-from=heinrich.schuchardt@canonical.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=canonical.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (4096-bit key,
 unprotected) header.d=canonical.com header.i=@canonical.com
 header.a=rsa-sha256 header.s=20251003 header.b=azBAgt61
Received: from smtp-relay-canonical-1.canonical.com
 (smtp-relay-canonical-1.canonical.com [185.125.188.121])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7279360606
 for <u-boot@lists.u-boot-project.org>; Fri,  1 Jan 2027 20:43:50 +0000 (UTC)
Received: from LT03.fritz.box (ip-084-119-040-110.um24.pools.vodafone-ip.de
 [84.119.40.110])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-canonical-1.canonical.com (Postfix) with ESMTPSA id 5CF773FC55; 
 Fri,  1 Jan 2027 20:43:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20251003; t=1798836228;
 bh=IEEm1etlFY+4wfJ+OsRmoUdJ+1mF/HqvjCkNkjB5ESg=;
 h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
 MIME-Version;
 b=azBAgt618G0j/zcssYrO3GUyaH3cwfDVgLV/sZYDQduVr9gFdSgSfNOWvS91cvmlK
 5VK7Uu6HDlCRJ59psWLYfanRAxv6PFlamfFZI55d/+QEHnVou0e/XTwyCGQ+xMrjYO
 IFu+X2c2C+LoiH3KCL1cWyHFc3QiiWi0x1F/X79+xQtPbZd0yB+dPOgKydXT6Ihtu+
 /AJ1XkvaXn9sXoCFvrSm+GtxilrkWicr9P6CxOibFRBgTQBEJ0T8Y3FxT0L9KMdd05
 9nqgEAVeOBwxHPqpCfd9rrc90lOP1trXYikDzEI2gREPjBU6ZQb6UJXozfDPvWVbW+
 40rHO0ofWhQkuTnczGqMSKE7Tpu5k8ANGFZ7qODHwh1wj70cC+ClFXd3f05hinQOm5
 4BiMnaePyG4sMZkHcwPkN/WkEKPnfUaJJLwxwcj9PGVVM2bXnV+k7Imra4ZRmwwQjF
 Fw0bwbW1TO11zUrfWeeaTyxgpCFwMG8GOvS++F+e3zXVwr6tv4ILJj4T/lgT7gy83v
 Esz+bJ4hToS10rU4q44cmQCxMvHR9lkYJi3CL3FHpvrVYPzSyt19zjwrXEGJ7yPwT6
 GBOjdJCLgMf9lrxwJ2+ym+rVEQ/4t5fGUMb+040Fe4l8bYr7fvh472AoDH4tJ3MmfH
 ZZBnEUNBc0bmpNz5rbzkZdFI=
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
To: Tim Ouyang <tim609@andestech.com>,
	Leo Liang <leo.liang@sifive.com>
Cc: Yao Zi <me@ziyao.cc>, Tom Rini <trini@konsulko.com>,
 Michal Simek <michal.simek@amd.com>,
 Nikita Shubin <nikita.shubin@maquefel.me>,
 Casey Connolly <casey.connolly@linaro.org>,
 Quentin Schulz <quentin.schulz@cherry.de>, u-boot@lists.u-boot-project.org,
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Subject: [PATCH 1/2] sysreset: add weak function sysreset_prepare()
Date: Fri,  1 Jan 2027 21:43:42 +0100
Message-ID: <20270101204343.2681171-2-heinrich.schuchardt@canonical.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101204343.2681171-1-heinrich.schuchardt@canonical.com>
References: <20270101204343.2681171-1-heinrich.schuchardt@canonical.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An architecture or board may need to restore state before the system is
reset.

Add a weak function sysreset_prepare() which sysreset_walk_halt() calls
before requesting the reset. The default implementation does nothing.

Signed-off-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
---
 drivers/sysreset/sysreset-uclass.c | 6 ++++++
 include/sysreset.h                 | 8 ++++++++
 2 files changed, 14 insertions(+)

diff --git a/drivers/sysreset/sysreset-uclass.c b/drivers/sysreset/sysreset-uclass.c
index 536ac727142..dd4380b0b5f 100644
--- a/drivers/sysreset/sysreset-uclass.c
+++ b/drivers/sysreset/sysreset-uclass.c
@@ -91,10 +91,16 @@ int sysreset_get_last_walk(void)
 	return value;
 }
 
+__weak void sysreset_prepare(void)
+{
+}
+
 void sysreset_walk_halt(enum sysreset_t type)
 {
 	int ret;
 
+	sysreset_prepare();
+
 	ret = sysreset_walk(type);
 
 	/* Wait for the reset to take effect */
diff --git a/include/sysreset.h b/include/sysreset.h
index ff20abdeed3..1b026c88cb3 100644
--- a/include/sysreset.h
+++ b/include/sysreset.h
@@ -118,6 +118,14 @@ int sysreset_walk(enum sysreset_t type);
  */
 int sysreset_get_last_walk(void);
 
+/**
+ * sysreset_prepare() - prepare for a system reset
+ *
+ * This is called by sysreset_walk_halt() before the reset is requested.
+ * The default implementation does nothing.
+ */
+void sysreset_prepare(void);
+
 /**
  * sysreset_walk_halt() - try to reset, otherwise halt
  *
-- 
2.53.0

