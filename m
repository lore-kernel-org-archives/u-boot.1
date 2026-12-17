Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD1F606A32E
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 18:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=K8oOOU/Q;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bVstZkN+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2FBE960F8B;
	Thu, 17 Dec 2026 18:55:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dEFxtlhC5Y6j; Thu, 17 Dec 2026 18:55:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6BE83608A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797533711;
	b=mBI0oTT47BNzraCSv406yWAqRSGBzgLbhK+tlKTB8ZUvUR6zWOZTIH4Y1jUows+hxpWp
	 d1d//ItPZutXFGWAGR+7iasghjy/XDzSbiciOJwb9aNY9BHAnP7YyEEBu5v439j3/8yrR
	 EZjy1XI3nF/VkHOqpVpK90X3QWxmw0t0rr2vkMcDyCE27shsYnOnQO+XU2A9ouw7wjxLi
	 mSuiI0qEllfKjBYx6xLQst1ji5akMtqzZzmjAN//o5YrlSSkGeDGidBvRAq8X/BcuK9MY
	 jmYYsYfjEdz24+I3RqAdqrq20q0PoBujQ/nq6rbf74ty5TR7fzTTP9oWM9lccKISQxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797533711;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=9myjxirbdH4W3ppLTE91LKioon74NizqFqyCBg2LopA=;
	b=aUrhG0+uiqfcNYmQBjm0UQpWkALSY1Et787FI7Bwa/GDs9oLXrPDONhYMxroV8fdD8dX
	 OdOyxBc6WyfkmS2w6bKYXNA2rnJLj2/yzrpaCpdp/sSMyf/4lsKQQUy0cgDBoCuNdoEMC
	 7n5PlWyCDVcWh+I7K+jdBthT1Xq7XlaM+VMGkSpBM2OzMCNEdqCPZcbsYz7fIDsDpGe6R
	 7k75v2wfCSm4tXGB9NDMFL7esKFPl6HDpcgUjz8X6hJO4CwYWnOUIJlt2PRETWasvj4Zj
	 BphVcATQzELq2RHvHWmO4UaI6dzTBZco3YIuH+tcG8x008IC4bhNp0p7A+xpfYGvl2g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797533711;
	bh=9myjxirbdH4W3ppLTE91LKioon74NizqFqyCBg2LopA=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=K8oOOU/Q+YMHB/Nn1oRiYrWcknz9UvoRW9yjYwZzXOaRkuR9onFTyuJO5IlA3Lc44
	 md7Vbsu0WNpOEN/ONCQTh4nM/AXv9083O9II2HbSvVo7233DcOw8039cTK/ZkklP3z
	 HUAJN/eGPFjrRRdjC8hhTJGnx1/3epYRXRyS8iQQH0cxVNjnnyy8tw8a+Db0c3Mlt6
	 mIlBK1LK8wODbUjbrsnBEcWq8KYeDgWGanFd7A61tEdVaspQvZobLWy23+qWVwQHv3
	 fGE2ISPAjPlYHq4Zm3eADkFDhZRW8PijII90D6myi0XRlmhhUWAHhvrOPlZOSaowW9
	 N29Wp3UWOnVFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6BE83608A8;
	Thu, 17 Dec 2026 18:55:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5CDBA2B1
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:55:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3ECEF4008F
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:55:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FEgFbTV_wzXn for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 18:55:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4011A40060
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=217.140.110.172
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=217.140.110.172;
 helo=foss.arm.com; envelope-from=vincent.stehle@arm.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256
 header.s=foss header.b=bVstZkN+
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4011A40060
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 18:55:07 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E56A6143D;
 Thu, 17 Dec 2026 10:55:03 -0800 (PST)
Received: from [127.0.1.1] (unknown [10.57.0.153])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2B4FC3F632;
 Thu, 17 Dec 2026 10:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1797533706; bh=yb9ZFdozU6NSBRhlWPLmIoCOQ7G01gkXF+Sp1Ulkg5w=;
 h=From:Date:Subject:To:Cc:From;
 b=bVstZkN+Rgli3S+JDhodj7hNxvvK6T3ld8XoJWdGUkd7WkueNI8Q7olxNpZ2PK0pT
 MzPFfZrxwNYfuZRS/4TQ6rSKk7o84xWYRhEcOrSZ/VXV8hYXJwTxKb6NjF0KcRElzD
 RgcvrcPdaWAvMDG7FwoW5XgvVzfG+MVWyYtGQ5lM=
From: =?utf-8?q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>
Date: Thu, 17 Dec 2026 19:55:02 +0100
Subject: [PATCH] efi_loader: fix capsule filenames sorting
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-qsort-v1-1-80502a74b8ae@arm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDVpR5C4iligg7EoOoikcXfF8
 kv+9wIIeSaBKgng6WThxUWYNIF+at1Iim00oMbCoCnVJovfVZflFq22lGuE2K6eBr6+n7r5LUc
 3U7+/Y7jvB5KD01RpAAAA
X-Change-ID: 20261217-qsort-b35d2d0de502
To: u-boot@lists.u-boot-project.org
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Tom Rini <trini@konsulko.com>, Hem Parekh <hemparekh1596@gmail.com>, 
 =?utf-8?q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3138;
 i=vincent.stehle@arm.com; h=from:subject:message-id;
 bh=yb9ZFdozU6NSBRhlWPLmIoCOQ7G01gkXF+Sp1Ulkg5w=;
 b=owEBbQGS/pANAwAKActJ+FZ2owaUAcsmYgBrJDAI5F0MR4eOCWcjYK6Tu9qamZ+3UGC/kKzoh
 gg98DAb/tiJATMEAAEKAB0WIQTXYBSgjlpQEXB4KmzLSfhWdqMGlAUCayQwCAAKCRDLSfhWdqMG
 lO3qCAC8qmdhp7l7Mc3o1QaYXg+CVKuClzB2hJ9oRi7WJOtCYQ3cWRduWoicnYatk8sJANKNLSX
 X+HRTufpe83wBvVW/68jDjcnrSwzZazcRQQsHUJCUrNZLCMm7fygT0lFmk8mD/Y/Ha4OZ5tF9GX
 fiVhzXdrLaz9mxTnh+EoufVQaZr6hgyi7QYqIVhQjVqh8WJOshdDcH8xt98I2rHjU0zJaggmu9s
 58MzzjcabGu54MYxEOBiVax7LbQgCr4CrlrxtfXJGtPuOJ8yZIHCQRC3vED2sqIa+WjnkpuzUt4
 3VztC+hGlYG1r3kLIY+05faNdWMLXz5TjFbilKCE+SJBDyJ/
X-Developer-Key: i=vincent.stehle@arm.com; a=openpgp;
 fpr=D76014A08E5A501170782A6CCB49F85676A30694
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The efi_capsule_scan_dir() function sorts an array of UTF-16 filenames
string pointers with the qsort() function, passing the u16_strcasecmp()
function directly as comparison function.

However, the comparison function in qsort() receives two pointers to the
two array elements to compare as arguments; two pointers to UTF-16 string
pointers (u16 **) in that case. This is one more pointer "level" than what
is expected by the u16_strcasecmp() function.

Fix this by introducing a new cmp_u16str() function doing the proper
pointers dereferences before calling u16_strcasecmp().

Signed-off-by: Vincent Stehlé <vincent.stehle@arm.com>
Cc: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Tom Rini <trini@konsulko.com>
---
This can be exercised on the sandbox with the following command:

  ./test/py/test.py --bd sandbox --build -k test_efi_capsule_fw3

For further verification, the test in test_capsule_firmware_raw.py can be
manually modified to change the order in which the capsules are copied:

  128  place_capsule_file(ubman, sorted(capsule_files, reverse=True))

In the test output, verify that the capsules are listed in reverse order:

  => fatls host 0:1 /EFI/UpdateCapsule
              ./
              ../
        106   Test02
        102   Test01

Also, verify in the test output that the capsules are considered in
alphabetical order:

  efi_launch_capsules() Applying capsule Test01 failed.
  efi_launch_capsules() Applying capsule Test02 failed.

(The failures are expected.)
---
 lib/efi_loader/efi_capsule.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/lib/efi_loader/efi_capsule.c b/lib/efi_loader/efi_capsule.c
index a77810fa15c..fb54f1f078c 100644
--- a/lib/efi_loader/efi_capsule.c
+++ b/lib/efi_loader/efi_capsule.c
@@ -1020,6 +1020,23 @@ out:
 	return ret;
 }
 
+/**
+ * cmp_u16str() - Wrap u16_strcasecmp() as a qsort() comparison function.
+ * @a:		First pointer to UTF-16 string pointer (u16 **) to compare.
+ * @b:		Second pointer to UTF-16 string pointer (u16 **) to compare.
+ *
+ * This function can be used to sort an array of UTF-16 string pointers
+ * with qsort().
+ *
+ * Return:	Same as u16_strcasecmp().
+ */
+static int cmp_u16str(const void *a, const void *b)
+{
+	const u16 *str_a = *(u16 **)a, *str_b = *(u16 **)b;
+
+	return u16_strcasecmp(str_a, str_b);
+}
+
 /**
  * efi_capsule_scan_dir - traverse a capsule directory in boot device
  * @files:	Array of file names
@@ -1123,8 +1140,7 @@ static efi_status_t efi_capsule_scan_dir(u16 ***files, unsigned int *num)
 	 *
 	 * TODO: special handling of rightmost period
 	 */
-	qsort(tmp_files, count, sizeof(*tmp_files),
-	      (int (*)(const void *, const void *))u16_strcasecmp);
+	qsort(tmp_files, count, sizeof(*tmp_files), cmp_u16str);
 	*files = tmp_files;
 	*num = count;
 	ret = EFI_SUCCESS;

---
base-commit: 05ef32987d314efbc811b99c6bf53815cf192727
change-id: 20261217-qsort-b35d2d0de502

Best regards,
--  
Vincent Stehlé <vincent.stehle@arm.com>

